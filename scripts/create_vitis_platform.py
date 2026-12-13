import subprocess
import os
import shutil
import sys
from pathlib import Path

import vitis

###############################################################################
# Configuration
###############################################################################

PLATFORM_NAME = "anzvp1202_platform"
DOMAIN_NAME   = "standalone_domain"

CPU = "psv_cortexa72_0"
OS  = "standalone"
DOMAIN_LIB = "lwip220"

###############################################################################
# Vitis Installation
###############################################################################

if os.environ.get("XILINX_VITIS"):
    VITIS_ROOT = Path(os.environ["XILINX_VITIS"])
elif shutil.which("vitis"):
    VITIS_ROOT = Path(shutil.which("vitis")).resolve().parent.parent
elif os.name == "nt":
    VITIS_ROOT = Path(r"C:\Xilinx\Vitis\2024.2")
else:
    raise RuntimeError("Set XILINX_VITIS or add vitis to PATH")

CONFIG_BSP = (
    VITIS_ROOT /
    "data" /
    "embeddedsw" /
    "scripts" /
    "pyesw" /
    "config_bsp.py"
)

LOPPER_PYTHON = Path(sys.executable)

###############################################################################
# Paths
###############################################################################

SCRIPT_DIR = Path(__file__).resolve().parent
ROOT_DIR   = SCRIPT_DIR.parent

WORKSPACE_DIR = ROOT_DIR / "workspace"
RELEASE_DIR   = ROOT_DIR / "release"
HARDWARE_DIR  = RELEASE_DIR / "hardware"

WORKSPACE_DIR.mkdir(exist_ok=True)
RELEASE_DIR.mkdir(exist_ok=True)
HARDWARE_DIR.mkdir(exist_ok=True)


def hardware_copy_is_stale(xsa, hw_dir):
    """
    True if a platform's own copy of the hardware design is missing or older
    than `xsa`.  Vitis stores the imported XSA under <platform>/hw/, so after
    build_it.tcl regenerates release/hardware/*.xsa the stored copy must be
    re-imported, else the BSP is generated from stale hardware and newly added
    peripherals are missing from xparameters.h.
    """
    copies = sorted(Path(hw_dir).glob("*.xsa")) if Path(hw_dir).is_dir() else []
    if not copies:
        return True

    src = os.stat(xsa)
    return any(os.stat(c).st_size != src.st_size or
               os.stat(c).st_mtime < src.st_mtime for c in copies)

###############################################################################
# Find XSA
###############################################################################

xsa_files = list(HARDWARE_DIR.glob("*.xsa"))

if not xsa_files:
    raise RuntimeError(
        f"No XSA found in {HARDWARE_DIR}"
    )

XSA = xsa_files[0].as_posix()

###############################################################################
# Banner
###############################################################################

print()
print("============================================================")
print("            ANZVP1202 Vitis Platform Builder")
print("============================================================")
print(f"Workspace : {WORKSPACE_DIR}")
print(f"XSA       : {XSA}")
print("============================================================")
print()

###############################################################################
# Create Client
###############################################################################

print("------------------------------------------------------------")
print("Creating Vitis Client")
print("------------------------------------------------------------")

client = vitis.create_client(
    workspace=str(WORKSPACE_DIR)
)

###############################################################################
# Create/Open Platform
###############################################################################

print()
print("------------------------------------------------------------")
print("Creating Platform")
print("------------------------------------------------------------")

try:

    platform = client.create_platform_component(
        name=PLATFORM_NAME,
        hw_design=XSA,
        cpu=CPU,
        os=OS,
        domain_name=DOMAIN_NAME
    )

    print("Platform Created")

except Exception as e:

    if "ALREADY_EXISTS" in str(e):

        print("Platform Already Exists")

        platform = client.get_component(
            PLATFORM_NAME
        )

        # A Vitis platform keeps its own copy of the hardware design under
        # <platform>/hw/.  If build_it.tcl regenerated release/hardware/*.xsa,
        # that copy is stale and the BSP would be generated from the old
        # hardware (new peripherals then miss from xparameters.h), so re-import.
        if hardware_copy_is_stale(XSA, WORKSPACE_DIR / PLATFORM_NAME / "hw"):
            print(f"Platform hardware copy is older than {XSA}, refreshing")
            platform.update_hw(hw_design=XSA)

    else:
        raise

#platform.build()
###############################################################################
# BSP Configuration
###############################################################################

domain = platform.get_domain(DOMAIN_NAME)

# add lwip; the 2026.1 CLI client fails both the query and a repeat add of an
# already configured library, so neither is allowed to abort the build - the
# platform created by this script already has lwip220 in its BSP settings.
try:
    configured_libs = [lib.get("name") for lib in domain.get_libs()]
except Exception as exc:
    print(f"WARNING: BSP library query failed ({exc}), assuming {DOMAIN_LIB} present")
    configured_libs = [DOMAIN_LIB]

if DOMAIN_LIB in configured_libs:
    print(f"Library {DOMAIN_LIB} already configured in the BSP")
else:
    try:
        domain.set_lib(DOMAIN_LIB)
    except Exception as exc:
        print(f"WARNING: adding {DOMAIN_LIB} failed ({exc}), continuing")

platform.build()

print()
print("------------------------------------------------------------")
print("Configuring BSP")
print("------------------------------------------------------------")

BSP_DIR = (
    WORKSPACE_DIR /
    PLATFORM_NAME /
    CPU /
    DOMAIN_NAME /
    "bsp"
)

REPO_YAML = (
    WORKSPACE_DIR /
    "_ide" /
    ".wsdata" /
    ".repo.yaml"
)

LWIP_SETTINGS = [

    # Enable DHCP
    "lwip220_dhcp:true",

]

# config_bsp.py runs bare "cmake" (and the BSP build runs "ninja"), which are
# only shipped inside Vitis, so hand the subprocess a PATH that has them.
TOOL_PATH = os.pathsep.join(
    str(p) for p in (VITIS_ROOT / "tps" / "lnx64" / "cmake-4.0.1" / "bin",
                     VITIS_ROOT / "bin")
)

SUBPROCESS_ENV = dict(
    os.environ,
    PATH=TOOL_PATH + os.pathsep + os.environ.get("PATH", "")
)

for setting in LWIP_SETTINGS:

    print(f"Apply BSP Setting : {setting}")

    subprocess.run(
        [
            str(LOPPER_PYTHON),
            str(CONFIG_BSP),
            "-d",
            str(BSP_DIR),
            "-st",
            "lwip220",
            setting,
            "-r",
            str(REPO_YAML)
        ],
        check=True,
        env=SUBPROCESS_ENV
    )

###############################################################################
# Rebuild Platform
###############################################################################

print()
print("------------------------------------------------------------")
print("Rebuilding Platform")
print("------------------------------------------------------------")

platform.build()

###############################################################################
# Locate XPFM
###############################################################################

xpfm = (
    WORKSPACE_DIR /
    PLATFORM_NAME /
    "export" /
    PLATFORM_NAME /
    f"{PLATFORM_NAME}.xpfm"
)

###############################################################################
# Summary
###############################################################################

print()
print("============================================================")
print("Platform Build Complete")
print("============================================================")
print(f"Platform : {PLATFORM_NAME}")
print(f"Domain   : {DOMAIN_NAME}")
print(f"XPFM     : {xpfm}")
print("============================================================")
print()

client.close()