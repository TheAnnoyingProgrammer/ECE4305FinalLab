transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xpm
vlib riviera/microblaze_v11_0_17
vlib riviera/xil_defaultlib
vlib riviera/proc_sys_reset_v5_0_17
vlib riviera/lmb_v10_v3_0_16
vlib riviera/lmb_bram_if_cntlr_v4_0_28
vlib riviera/blk_mem_gen_v8_4_13
vlib riviera/axi_lite_ipif_v3_1_0
vlib riviera/mdm_v3_2_30
vlib riviera/iomodule_v3_1_14

vmap xpm riviera/xpm
vmap microblaze_v11_0_17 riviera/microblaze_v11_0_17
vmap xil_defaultlib riviera/xil_defaultlib
vmap proc_sys_reset_v5_0_17 riviera/proc_sys_reset_v5_0_17
vmap lmb_v10_v3_0_16 riviera/lmb_v10_v3_0_16
vmap lmb_bram_if_cntlr_v4_0_28 riviera/lmb_bram_if_cntlr_v4_0_28
vmap blk_mem_gen_v8_4_13 riviera/blk_mem_gen_v8_4_13
vmap axi_lite_ipif_v3_1_0 riviera/axi_lite_ipif_v3_1_0
vmap mdm_v3_2_30 riviera/mdm_v3_2_30
vmap iomodule_v3_1_14 riviera/iomodule_v3_1_14

vlog -work xpm  -incr "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" -l xpm -l microblaze_v11_0_17 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_28 -l blk_mem_gen_v8_4_13 -l axi_lite_ipif_v3_1_0 -l mdm_v3_2_30 -l iomodule_v3_1_14 \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work microblaze_v11_0_17 -93  -incr \
"../../../ipstatic/hdl/microblaze_v11_0_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_0/sim/bd_fc5c_0_microblaze_I_0.vhd" \

vcom -work proc_sys_reset_v5_0_17 -93  -incr \
"../../../ipstatic/hdl/proc_sys_reset_v5_0_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_1/sim/bd_fc5c_0_rst_0_0.vhd" \

vcom -work lmb_v10_v3_0_16 -93  -incr \
"../../../ipstatic/hdl/lmb_v10_v3_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_2/sim/bd_fc5c_0_ilmb_0.vhd" \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_3/sim/bd_fc5c_0_dlmb_0.vhd" \

vcom -work lmb_bram_if_cntlr_v4_0_28 -93  -incr \
"../../../ipstatic/hdl/lmb_bram_if_cntlr_v4_0_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_4/sim/bd_fc5c_0_dlmb_cntlr_0.vhd" \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_5/sim/bd_fc5c_0_ilmb_cntlr_0.vhd" \

vlog -work blk_mem_gen_v8_4_13  -incr -v2k5 "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" -l xpm -l microblaze_v11_0_17 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_28 -l blk_mem_gen_v8_4_13 -l axi_lite_ipif_v3_1_0 -l mdm_v3_2_30 -l iomodule_v3_1_14 \
"../../../ipstatic/simulation/blk_mem_gen_v8_4.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" -l xpm -l microblaze_v11_0_17 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_28 -l blk_mem_gen_v8_4_13 -l axi_lite_ipif_v3_1_0 -l mdm_v3_2_30 -l iomodule_v3_1_14 \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_6/sim/bd_fc5c_0_lmb_bram_I_0.v" \

vcom -work axi_lite_ipif_v3_1_0 -93  -incr \
"../../../ipstatic/hdl/axi_lite_ipif_v3_1_rfs.vhd" \

vcom -work mdm_v3_2_30 -93  -incr \
"../../../ipstatic/hdl/mdm_v3_2_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_7/sim/bd_fc5c_0_mdm_0_0.vhd" \

vcom -work iomodule_v3_1_14 -93  -incr \
"../../../ipstatic/hdl/iomodule_v3_1_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/ip/ip_9/sim/bd_fc5c_0_iomodule_0_0.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" -l xpm -l microblaze_v11_0_17 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_28 -l blk_mem_gen_v8_4_13 -l axi_lite_ipif_v3_1_0 -l mdm_v3_2_30 -l iomodule_v3_1_14 \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/bd_0/sim/bd_fc5c_0.v" \
"../../../../Final_Labratory.gen/sources_1/ip/microblaze_mcs_0/sim/microblaze_mcs_0.v" \

vlog -work xil_defaultlib \
"glbl.v"

