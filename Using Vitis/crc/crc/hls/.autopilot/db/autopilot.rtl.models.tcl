set SynModuleInfo {
  {SRCNAME mykernel MODELNAME mykernel RTLNAME mykernel IS_TOP 1
    SUBMODULES {
      {MODELNAME mykernel_bitselect_1ns_132ns_32ns_1_1_1 RTLNAME mykernel_bitselect_1ns_132ns_32ns_1_1_1 BINDTYPE op TYPE bitselect IMPL auto}
      {MODELNAME mykernel_flow_control_loop_pipe RTLNAME mykernel_flow_control_loop_pipe BINDTYPE interface TYPE internal_upc_flow_control INSTNAME mykernel_flow_control_loop_pipe_U}
    }
  }
}
