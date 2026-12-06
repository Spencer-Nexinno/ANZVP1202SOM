# 2026-11-20T10:27:57.963476586
import vitis

client = vitis.create_client()
client.set_workspace(path="workspace")

comp = client.create_app_component(name="Board_Test",platform = "$COMPONENT_LOCATION/../anzvp1202_platform/export/anzvp1202_platform/anzvp1202_platform.xpfm",domain = "standalone_domain",template = "empty_application")

comp = client.get_component(name="Board_Test")
comp.build()

vitis.dispose()

