// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Wed Dec  2 00:45:19 2026
// Host        : Main-Frame running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ mmcm_fpro_stub.v
// Design      : mmcm_fpro
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CORE_GENERATION_INFO = "mmcm_fpro,clk_wiz_v6_0_19_0_0,{component_name=mmcm_fpro,use_phase_alignment=true,use_min_o_jitter=false,use_max_i_jitter=false,use_dyn_phase_shift=false,use_inclk_switchover=false,use_dyn_reconfig=false,enable_axi=0,feedback_source=FDBK_AUTO,PRIMITIVE=MMCM,num_out_clk=4,clkin1_period=10.000,clkin2_period=10.000,use_power_down=false,use_reset=true,use_locked=true,use_inclk_stopped=false,feedback_type=SINGLE,CLOCK_MGR_TYPE=NA,manual_override=false}" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(clk_100M, clk_25M, clk_40M, clk_67M, reset, locked, 
  clk_in_100M)
/* synthesis syn_black_box black_box_pad_pin="reset,locked,clk_in_100M" */
/* synthesis syn_force_seq_prim="clk_100M" */
/* synthesis syn_force_seq_prim="clk_25M" */
/* synthesis syn_force_seq_prim="clk_40M" */
/* synthesis syn_force_seq_prim="clk_67M" */;
  output clk_100M /* synthesis syn_isclock = 1 */;
  output clk_25M /* synthesis syn_isclock = 1 */;
  output clk_40M /* synthesis syn_isclock = 1 */;
  output clk_67M /* synthesis syn_isclock = 1 */;
  input reset;
  output locked;
  input clk_in_100M;
endmodule
