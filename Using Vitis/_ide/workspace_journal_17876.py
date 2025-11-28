# 2025-11-20T19:17:12.933787200
import vitis

client = vitis.create_client()
client.set_workspace(path="E:/CRCverilogHLS")

comp = client.create_hls_component(name = "crc",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.get_component(name="crc")
comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

