transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+vram_0  -L xil_defaultlib -L xpm -L blk_mem_gen_v8_4_11 -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.vram_0 xil_defaultlib.glbl

do {vram_0.udo}

run 1000ns

endsim

quit -force
