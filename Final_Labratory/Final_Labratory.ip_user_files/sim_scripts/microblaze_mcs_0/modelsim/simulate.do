onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc"  -L xil_defaultlib -L xpm -L microblaze_v11_0_17 -L proc_sys_reset_v5_0_17 -L lmb_v10_v3_0_16 -L lmb_bram_if_cntlr_v4_0_28 -L blk_mem_gen_v8_4_13 -L axi_lite_ipif_v3_1_0 -L mdm_v3_2_30 -L iomodule_v3_1_14 -L unisims_ver -L unimacro_ver -L secureip -lib xil_defaultlib xil_defaultlib.microblaze_mcs_0 xil_defaultlib.glbl

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {microblaze_mcs_0.udo}

run 1000ns

quit -force
