transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xilinx_vip
vlib riviera/xpm
vlib riviera/axi_infrastructure_v1_1_0
vlib riviera/axi_vip_v1_1_16
vlib riviera/processing_system7_vip_v1_0_18
vlib riviera/xil_defaultlib
vlib riviera/lib_cdc_v1_0_2
vlib riviera/proc_sys_reset_v5_0_14
vlib riviera/lib_pkg_v1_0_3
vlib riviera/fifo_generator_v13_2_9
vlib riviera/lib_fifo_v1_0_18
vlib riviera/lib_srl_fifo_v1_0_3
vlib riviera/axi_datamover_v5_1_32
vlib riviera/axi_sg_v4_1_17
vlib riviera/axi_dma_v7_1_31
vlib riviera/xlconcat_v2_1_5
vlib riviera/generic_baseblocks_v2_1_1
vlib riviera/axi_data_fifo_v2_1_29
vlib riviera/axi_register_slice_v2_1_30
vlib riviera/axi_protocol_converter_v2_1_30
vlib riviera/axi_clock_converter_v2_1_29
vlib riviera/blk_mem_gen_v8_4_7
vlib riviera/axi_dwidth_converter_v2_1_30

vmap xilinx_vip riviera/xilinx_vip
vmap xpm riviera/xpm
vmap axi_infrastructure_v1_1_0 riviera/axi_infrastructure_v1_1_0
vmap axi_vip_v1_1_16 riviera/axi_vip_v1_1_16
vmap processing_system7_vip_v1_0_18 riviera/processing_system7_vip_v1_0_18
vmap xil_defaultlib riviera/xil_defaultlib
vmap lib_cdc_v1_0_2 riviera/lib_cdc_v1_0_2
vmap proc_sys_reset_v5_0_14 riviera/proc_sys_reset_v5_0_14
vmap lib_pkg_v1_0_3 riviera/lib_pkg_v1_0_3
vmap fifo_generator_v13_2_9 riviera/fifo_generator_v13_2_9
vmap lib_fifo_v1_0_18 riviera/lib_fifo_v1_0_18
vmap lib_srl_fifo_v1_0_3 riviera/lib_srl_fifo_v1_0_3
vmap axi_datamover_v5_1_32 riviera/axi_datamover_v5_1_32
vmap axi_sg_v4_1_17 riviera/axi_sg_v4_1_17
vmap axi_dma_v7_1_31 riviera/axi_dma_v7_1_31
vmap xlconcat_v2_1_5 riviera/xlconcat_v2_1_5
vmap generic_baseblocks_v2_1_1 riviera/generic_baseblocks_v2_1_1
vmap axi_data_fifo_v2_1_29 riviera/axi_data_fifo_v2_1_29
vmap axi_register_slice_v2_1_30 riviera/axi_register_slice_v2_1_30
vmap axi_protocol_converter_v2_1_30 riviera/axi_protocol_converter_v2_1_30
vmap axi_clock_converter_v2_1_29 riviera/axi_clock_converter_v2_1_29
vmap blk_mem_gen_v8_4_7 riviera/blk_mem_gen_v8_4_7
vmap axi_dwidth_converter_v2_1_30 riviera/axi_dwidth_converter_v2_1_30

vlog -work xilinx_vip  -incr "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"C:/Xilinx/Vivado/2023.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/Xilinx/Vivado/2023.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"C:/Xilinx/Vivado/2023.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"C:/Xilinx/Vivado/2023.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work axi_infrastructure_v1_1_0  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_vip_v1_1_16  -incr "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/fd36/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work processing_system7_vip_v1_0_18  -incr "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl/processing_system7_vip_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0.v" \

vcom -work lib_cdc_v1_0_2 -93  -incr \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/ef1e/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work proc_sys_reset_v5_0_14 -93  -incr \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/408c/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_rst_ps7_0_100M_0/sim/design_1_rst_ps7_0_100M_0.vhd" \

vcom -work lib_pkg_v1_0_3 -93  -incr \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/56d9/hdl/lib_pkg_v1_0_rfs.vhd" \

vlog -work fifo_generator_v13_2_9  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/ac72/simulation/fifo_generator_vlog_beh.v" \

vcom -work fifo_generator_v13_2_9 -93  -incr \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/ac72/hdl/fifo_generator_v13_2_rfs.vhd" \

vlog -work fifo_generator_v13_2_9  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/ac72/hdl/fifo_generator_v13_2_rfs.v" \

vcom -work lib_fifo_v1_0_18 -93  -incr \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/1531/hdl/lib_fifo_v1_0_rfs.vhd" \

vcom -work lib_srl_fifo_v1_0_3 -93  -incr \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/02c4/hdl/lib_srl_fifo_v1_0_rfs.vhd" \

vcom -work axi_datamover_v5_1_32 -93  -incr \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/9c00/hdl/axi_datamover_v5_1_vh_rfs.vhd" \

vcom -work axi_sg_v4_1_17 -93  -incr \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/1b4d/hdl/axi_sg_v4_1_rfs.vhd" \

vcom -work axi_dma_v7_1_31 -93  -incr \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/11f1/hdl/axi_dma_v7_1_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_axi_dma_0_1/sim/design_1_axi_dma_0_1.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ip/design_1_dac_0_4/src/ila_0/sim/ila_0.v" \
"../../../bd/design_1/ipshared/0af3/hdl/dac_v1_0_S00_AXIS.v" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ipshared/0af3/src/DAC_wrapper.sv" \
"../../../bd/design_1/ipshared/0af3/src/fifo.sv" \
"../../../bd/design_1/ipshared/0af3/src/spi.sv" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ipshared/0af3/hdl/dac_v1_0.v" \
"../../../bd/design_1/ip/design_1_dac_0_4/sim/design_1_dac_0_4.v" \
"../../../bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/sim/ila_adc_rst.v" \
"../../../bd/design_1/ipshared/8855/hdl/adc_v1_0_M01_AXIS.v" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ipshared/8855/src/comm_sys.sv" \
"../../../bd/design_1/ipshared/8855/src/core_spi.sv" \
"../../../bd/design_1/ipshared/8855/src/data_analyzer.sv" \
"../../../bd/design_1/ipshared/8855/src/fifo_rx.sv" \
"../../../bd/design_1/ipshared/8855/src/median_filter.sv" \
"../../../bd/design_1/ipshared/8855/src/sck_gen.sv" \
"../../../bd/design_1/ipshared/8855/src/temp_wrapper.sv" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ipshared/8855/hdl/adc_v1_0.v" \
"../../../bd/design_1/ip/design_1_adc_0_3/sim/design_1_adc_0_3.v" \

vlog -work xlconcat_v2_1_5  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/147b/hdl/xlconcat_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ip/design_1_xlconcat_0_0/sim/design_1_xlconcat_0_0.v" \
"../../../bd/design_1/ip/design_1_ila_0_0/sim/design_1_ila_0_0.v" \
"../../../bd/design_1/ip/design_1_ila_0_1/sim/design_1_ila_0_1.v" \
"../../../bd/design_1/ip/design_1_ila_0_2/sim/design_1_ila_0_2.v" \
"../../../bd/design_1/sim/design_1.v" \

vlog -work generic_baseblocks_v2_1_1  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/10ab/hdl/generic_baseblocks_v2_1_vl_rfs.v" \

vlog -work axi_data_fifo_v2_1_29  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/7964/hdl/axi_data_fifo_v2_1_vl_rfs.v" \

vlog -work axi_register_slice_v2_1_30  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/85f1/hdl/axi_register_slice_v2_1_vl_rfs.v" \

vlog -work axi_protocol_converter_v2_1_30  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/3956/hdl/axi_protocol_converter_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0.v" \
"../../../bd/design_1/ip/design_1_auto_pc_1/sim/design_1_auto_pc_1.v" \
"../../../bd/design_1/ip/design_1_auto_pc_2/sim/design_1_auto_pc_2.v" \

vlog -work axi_clock_converter_v2_1_29  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/fac0/hdl/axi_clock_converter_v2_1_vl_rfs.v" \

vlog -work blk_mem_gen_v8_4_7  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/3c0c/simulation/blk_mem_gen_v8_4.v" \

vlog -work axi_dwidth_converter_v2_1_30  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/faff/hdl/axi_dwidth_converter_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ip/design_1_auto_us_0/sim/design_1_auto_us_0.v" \

vlog -work xil_defaultlib \
"glbl.v"

