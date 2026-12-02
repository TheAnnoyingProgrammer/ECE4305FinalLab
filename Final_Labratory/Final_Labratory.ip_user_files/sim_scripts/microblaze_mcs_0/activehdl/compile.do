transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib activehdl/xpm
vlib activehdl/microblaze_v11_0_17
vlib activehdl/xil_defaultlib
vlib activehdl/proc_sys_reset_v5_0_17
vlib activehdl/lmb_v10_v3_0_16
vlib activehdl/lmb_bram_if_cntlr_v4_0_28
vlib activehdl/blk_mem_gen_v8_4_13
vlib activehdl/axi_lite_ipif_v3_1_0
vlib activehdl/mdm_v3_2_30
vlib activehdl/iomodule_v3_1_14

vmap xpm activehdl/xpm
vmap microblaze_v11_0_17 activehdl/microblaze_v11_0_17
vmap xil_defaultlib activehdl/xil_defaultlib
vmap proc_sys_reset_v5_0_17 activehdl/proc_sys_reset_v5_0_17
vmap lmb_v10_v3_0_16 activehdl/lmb_v10_v3_0_16
vmap lmb_bram_if_cntlr_v4_0_28 activehdl/lmb_bram_if_cntlr_v4_0_28
vmap blk_mem_gen_v8_4_13 activehdl/blk_mem_gen_v8_4_13
vmap axi_lite_ipif_v3_1_0 activehdl/axi_lite_ipif_v3_1_0
vmap mdm_v3_2_30 activehdl/mdm_v3_2_30
vmap iomodule_v3_1_14 activehdl/iomodule_v3_1_14

vlog -work xpm  -sv2k12 "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" -l xpm -l microblaze_v11_0_17 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_28 -l blk_mem_gen_v8_4_13 -l axi_lite_ipif_v3_1_0 -l mdm_v3_2_30 -l iomodule_v3_1_14 \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work microblaze_v11_0_17 -93  \
"../../../ipstatic/hdl/microblaze_v11_0_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_0/sim/bd_fc5c_0_microblaze_I_0.vhd" \

vcom -work proc_sys_reset_v5_0_17 -93  \
"../../../ipstatic/hdl/proc_sys_reset_v5_0_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_1/sim/bd_fc5c_0_rst_0_0.vhd" \

vcom -work lmb_v10_v3_0_16 -93  \
"../../../ipstatic/hdl/lmb_v10_v3_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_2/sim/bd_fc5c_0_ilmb_0.vhd" \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_3/sim/bd_fc5c_0_dlmb_0.vhd" \

vcom -work lmb_bram_if_cntlr_v4_0_28 -93  \
"../../../ipstatic/hdl/lmb_bram_if_cntlr_v4_0_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_4/sim/bd_fc5c_0_dlmb_cntlr_0.vhd" \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_5/sim/bd_fc5c_0_ilmb_cntlr_0.vhd" \

vlog -work blk_mem_gen_v8_4_13  -v2k5 "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" -l xpm -l microblaze_v11_0_17 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_28 -l blk_mem_gen_v8_4_13 -l axi_lite_ipif_v3_1_0 -l mdm_v3_2_30 -l iomodule_v3_1_14 \
"../../../ipstatic/simulation/blk_mem_gen_v8_4.v" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" -l xpm -l microblaze_v11_0_17 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_28 -l blk_mem_gen_v8_4_13 -l axi_lite_ipif_v3_1_0 -l mdm_v3_2_30 -l iomodule_v3_1_14 \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_6/sim/bd_fc5c_0_lmb_bram_I_0.v" \

vcom -work axi_lite_ipif_v3_1_0 -93  \
"../../../ipstatic/hdl/axi_lite_ipif_v3_1_rfs.vhd" \

vcom -work mdm_v3_2_30 -93  \
"../../../ipstatic/hdl/mdm_v3_2_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_7/sim/bd_fc5c_0_mdm_0_0.vhd" \

vcom -work iomodule_v3_1_14 -93  \
"../../../ipstatic/hdl/iomodule_v3_1_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_9/sim/bd_fc5c_0_iomodule_0_0.vhd" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" -l xpm -l microblaze_v11_0_17 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_28 -l blk_mem_gen_v8_4_13 -l axi_lite_ipif_v3_1_0 -l mdm_v3_2_30 -l iomodule_v3_1_14 \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/sim/bd_fc5c_0.v" \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/sim/microblaze_mcs_0.v" \

vlog -work xil_defaultlib \
"glbl.v"

