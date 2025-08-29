transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib activehdl/xilinx_vip
vlib activehdl/xpm
vlib activehdl/axi_infrastructure_v1_1_0
vlib activehdl/axi_vip_v1_1_16
vlib activehdl/processing_system7_vip_v1_0_18
vlib activehdl/xil_defaultlib
vlib activehdl/lib_cdc_v1_0_2
vlib activehdl/proc_sys_reset_v5_0_14
vlib activehdl/lib_pkg_v1_0_3
vlib activehdl/fifo_generator_v13_2_9
vlib activehdl/lib_fifo_v1_0_18
vlib activehdl/lib_srl_fifo_v1_0_3
vlib activehdl/axi_datamover_v5_1_32
vlib activehdl/axi_sg_v4_1_17
vlib activehdl/axi_dma_v7_1_31
vlib activehdl/xlconcat_v2_1_5
vlib activehdl/generic_baseblocks_v2_1_1
vlib activehdl/axi_data_fifo_v2_1_29
vlib activehdl/axi_register_slice_v2_1_30
vlib activehdl/axi_protocol_converter_v2_1_30
vlib activehdl/axi_clock_converter_v2_1_29
vlib activehdl/blk_mem_gen_v8_4_7
vlib activehdl/axi_dwidth_converter_v2_1_30

vmap xilinx_vip activehdl/xilinx_vip
vmap xpm activehdl/xpm
vmap axi_infrastructure_v1_1_0 activehdl/axi_infrastructure_v1_1_0
vmap axi_vip_v1_1_16 activehdl/axi_vip_v1_1_16
vmap processing_system7_vip_v1_0_18 activehdl/processing_system7_vip_v1_0_18
vmap xil_defaultlib activehdl/xil_defaultlib
vmap lib_cdc_v1_0_2 activehdl/lib_cdc_v1_0_2
vmap proc_sys_reset_v5_0_14 activehdl/proc_sys_reset_v5_0_14
vmap lib_pkg_v1_0_3 activehdl/lib_pkg_v1_0_3
vmap fifo_generator_v13_2_9 activehdl/fifo_generator_v13_2_9
vmap lib_fifo_v1_0_18 activehdl/lib_fifo_v1_0_18
vmap lib_srl_fifo_v1_0_3 activehdl/lib_srl_fifo_v1_0_3
vmap axi_datamover_v5_1_32 activehdl/axi_datamover_v5_1_32
vmap axi_sg_v4_1_17 activehdl/axi_sg_v4_1_17
vmap axi_dma_v7_1_31 activehdl/axi_dma_v7_1_31
vmap xlconcat_v2_1_5 activehdl/xlconcat_v2_1_5
vmap generic_baseblocks_v2_1_1 activehdl/generic_baseblocks_v2_1_1
vmap axi_data_fifo_v2_1_29 activehdl/axi_data_fifo_v2_1_29
vmap axi_register_slice_v2_1_30 activehdl/axi_register_slice_v2_1_30
vmap axi_protocol_converter_v2_1_30 activehdl/axi_protocol_converter_v2_1_30
vmap axi_clock_converter_v2_1_29 activehdl/axi_clock_converter_v2_1_29
vmap blk_mem_gen_v8_4_7 activehdl/blk_mem_gen_v8_4_7
vmap axi_dwidth_converter_v2_1_30 activehdl/axi_dwidth_converter_v2_1_30

vlog -work xilinx_vip  -sv2k12 "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"C:/Xilinx/Vivado/2023.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -sv2k12 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"C:/Xilinx/Vivado/2023.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/Xilinx/Vivado/2023.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"C:/Xilinx/Vivado/2023.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  \
"C:/Xilinx/Vivado/2023.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work axi_infrastructure_v1_1_0  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_vip_v1_1_16  -sv2k12 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/fd36/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work processing_system7_vip_v1_0_18  -sv2k12 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl/processing_system7_vip_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0.v" \

vcom -work lib_cdc_v1_0_2 -93  \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/ef1e/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work proc_sys_reset_v5_0_14 -93  \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/408c/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../bd/design_1/ip/design_1_rst_ps7_0_100M_0/sim/design_1_rst_ps7_0_100M_0.vhd" \

vcom -work lib_pkg_v1_0_3 -93  \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/56d9/hdl/lib_pkg_v1_0_rfs.vhd" \

vlog -work fifo_generator_v13_2_9  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/ac72/simulation/fifo_generator_vlog_beh.v" \

vcom -work fifo_generator_v13_2_9 -93  \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/ac72/hdl/fifo_generator_v13_2_rfs.vhd" \

vlog -work fifo_generator_v13_2_9  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/ac72/hdl/fifo_generator_v13_2_rfs.v" \

vcom -work lib_fifo_v1_0_18 -93  \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/1531/hdl/lib_fifo_v1_0_rfs.vhd" \

vcom -work lib_srl_fifo_v1_0_3 -93  \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/02c4/hdl/lib_srl_fifo_v1_0_rfs.vhd" \

vcom -work axi_datamover_v5_1_32 -93  \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/9c00/hdl/axi_datamover_v5_1_vh_rfs.vhd" \

vcom -work axi_sg_v4_1_17 -93  \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/1b4d/hdl/axi_sg_v4_1_rfs.vhd" \

vcom -work axi_dma_v7_1_31 -93  \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/11f1/hdl/axi_dma_v7_1_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../bd/design_1/ip/design_1_axi_dma_0_1/sim/design_1_axi_dma_0_1.vhd" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ip/design_1_dac_0_4/src/ila_0/sim/ila_0.v" \
"../../../bd/design_1/ipshared/0af3/hdl/dac_v1_0_S00_AXIS.v" \

vlog -work xil_defaultlib  -sv2k12 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ipshared/0af3/src/DAC_wrapper.sv" \
"../../../bd/design_1/ipshared/0af3/src/fifo.sv" \
"../../../bd/design_1/ipshared/0af3/src/spi.sv" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ipshared/0af3/hdl/dac_v1_0.v" \
"../../../bd/design_1/ip/design_1_dac_0_4/sim/design_1_dac_0_4.v" \
"../../../bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/sim/ila_adc_rst.v" \
"../../../bd/design_1/ipshared/8855/hdl/adc_v1_0_M01_AXIS.v" \

vlog -work xil_defaultlib  -sv2k12 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ipshared/8855/src/comm_sys.sv" \
"../../../bd/design_1/ipshared/8855/src/core_spi.sv" \
"../../../bd/design_1/ipshared/8855/src/data_analyzer.sv" \
"../../../bd/design_1/ipshared/8855/src/fifo_rx.sv" \
"../../../bd/design_1/ipshared/8855/src/median_filter.sv" \
"../../../bd/design_1/ipshared/8855/src/sck_gen.sv" \
"../../../bd/design_1/ipshared/8855/src/temp_wrapper.sv" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ipshared/8855/hdl/adc_v1_0.v" \
"../../../bd/design_1/ip/design_1_adc_0_3/sim/design_1_adc_0_3.v" \

vlog -work xlconcat_v2_1_5  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/147b/hdl/xlconcat_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ip/design_1_xlconcat_0_0/sim/design_1_xlconcat_0_0.v" \
"../../../bd/design_1/ip/design_1_ila_0_0/sim/design_1_ila_0_0.v" \
"../../../bd/design_1/ip/design_1_ila_0_1/sim/design_1_ila_0_1.v" \
"../../../bd/design_1/ip/design_1_ila_0_2/sim/design_1_ila_0_2.v" \
"../../../bd/design_1/sim/design_1.v" \

vlog -work generic_baseblocks_v2_1_1  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/10ab/hdl/generic_baseblocks_v2_1_vl_rfs.v" \

vlog -work axi_data_fifo_v2_1_29  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/7964/hdl/axi_data_fifo_v2_1_vl_rfs.v" \

vlog -work axi_register_slice_v2_1_30  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/85f1/hdl/axi_register_slice_v2_1_vl_rfs.v" \

vlog -work axi_protocol_converter_v2_1_30  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/3956/hdl/axi_protocol_converter_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0.v" \
"../../../bd/design_1/ip/design_1_auto_pc_1/sim/design_1_auto_pc_1.v" \
"../../../bd/design_1/ip/design_1_auto_pc_2/sim/design_1_auto_pc_2.v" \

vlog -work axi_clock_converter_v2_1_29  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/fac0/hdl/axi_clock_converter_v2_1_vl_rfs.v" \

vlog -work blk_mem_gen_v8_4_7  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/3c0c/simulation/blk_mem_gen_v8_4.v" \

vlog -work axi_dwidth_converter_v2_1_30  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../../empty.gen/sources_1/bd/design_1/ipshared/faff/hdl/axi_dwidth_converter_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/570d/hdl" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_dac_0_4/src/ila_0/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ip/design_1_adc_0_3/src/ila_adc_rst/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/e2ba/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/a29c/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/ae90/hdl/verilog" "+incdir+../../../../empty.gen/sources_1/bd/design_1/ipshared/0e59/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_16 -l processing_system7_vip_v1_0_18 -l xil_defaultlib -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l lib_pkg_v1_0_3 -l fifo_generator_v13_2_9 -l lib_fifo_v1_0_18 -l lib_srl_fifo_v1_0_3 -l axi_datamover_v5_1_32 -l axi_sg_v4_1_17 -l axi_dma_v7_1_31 -l xlconcat_v2_1_5 -l generic_baseblocks_v2_1_1 -l axi_data_fifo_v2_1_29 -l axi_register_slice_v2_1_30 -l axi_protocol_converter_v2_1_30 -l axi_clock_converter_v2_1_29 -l blk_mem_gen_v8_4_7 -l axi_dwidth_converter_v2_1_30 \
"../../../bd/design_1/ip/design_1_auto_us_0/sim/design_1_auto_us_0.v" \

vlog -work xil_defaultlib \
"glbl.v"

