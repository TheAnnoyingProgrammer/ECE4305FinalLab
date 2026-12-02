# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "")
  file(REMOVE_RECURSE
  "C:\\Users\\mahaq\\Desktop\\012_Vitus_Compliance\\Final_Project_Go_Crazy\\Final_Firmwere\\microblaze_I\\standalone_microblaze_I\\bsp\\include\\sleep.h"
  "C:\\Users\\mahaq\\Desktop\\012_Vitus_Compliance\\Final_Project_Go_Crazy\\Final_Firmwere\\microblaze_I\\standalone_microblaze_I\\bsp\\include\\xiltimer.h"
  "C:\\Users\\mahaq\\Desktop\\012_Vitus_Compliance\\Final_Project_Go_Crazy\\Final_Firmwere\\microblaze_I\\standalone_microblaze_I\\bsp\\include\\xtimer_config.h"
  "C:\\Users\\mahaq\\Desktop\\012_Vitus_Compliance\\Final_Project_Go_Crazy\\Final_Firmwere\\microblaze_I\\standalone_microblaze_I\\bsp\\lib\\libxiltimer.a"
  )
endif()
