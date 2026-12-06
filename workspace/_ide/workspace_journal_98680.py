# 2026-11-20T10:12:43.818971093
import vitis

client = vitis.create_client()
client.set_workspace(path="workspace")

platform = client.create_platform_component(name = "anzvp1202_platform",hw_design = "$COMPONENT_LOCATION/../../release/hardware/ANZVP1202SOM_01.xsa",os = "standalone",cpu = "psv_cortexa72_0",domain_name = "standalone_domain")

platform = client.get_component(name="anzvp1202_platform")
domain = platform.get_domain(name="standalone_domain")

domain = platform.get_domain(name="standalone_domain")

status = domain.set_lib(lib_name="lwip220")

status = platform.build()

status = platform.build()

vitis.dispose()

