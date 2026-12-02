set_property SRC_FILE_INFO {cfile:c:/Users/mahaq/Desktop/012_Vitus_Compliance/Final_Project_Go_Crazy/Final_Labratory/Final_Labratory.gen/sources_1/ip/mmcm_fpro/mmcm_fpro.xdc rfile:../../../Final_Labratory.gen/sources_1/ip/mmcm_fpro/mmcm_fpro.xdc id:1 order:EARLY scoped_inst:inst} [current_design]
current_instance inst
set_property src_info {type:SCOPED_XDC file:1 line:54 export:INPUT save:INPUT read:READ} [current_design]
set_input_jitter [get_clocks -of_objects [get_ports clk_in_100M]] 0.100
