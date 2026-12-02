transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+mmcm_fpro  -L xil_defaultlib -L xpm -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.mmcm_fpro xil_defaultlib.glbl

do {mmcm_fpro.udo}

run 1000ns

endsim

quit -force
