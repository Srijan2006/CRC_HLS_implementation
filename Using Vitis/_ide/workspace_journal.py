# 2025-11-20T22:35:04.725546200
import vitis

client = vitis.create_client()
client.set_workspace(path="E:/CRCverilogHLS")

comp = client.get_component(name="crc")
comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="CO_SIMULATION")

vitis.dispose()

