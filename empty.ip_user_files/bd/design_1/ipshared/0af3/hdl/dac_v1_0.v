
`timescale 1 ns / 1 ps

	module dac_v1_0 #
	(
		// Users to add parameters here

		// User parameters ends
		// Do not modify the parameters beyond this line


		// Parameters of Axi Slave Bus Interface S00_AXIS
		parameter integer C_S00_AXIS_TDATA_WIDTH	= 32
	)
	(
		// Users to add ports here
        output wire [31:0]  ila_dat,
        output wire         ila_tready,
        output wire         ila_tvalid,
        
        output wire             JB1, 
        output wire             JB2,
        output wire             JB3,
        output wire             JB4,
		// User ports ends
		// Do not modify the ports beyond this line


		// Ports of Axi Slave Bus Interface S00_AXIS
		input wire  s00_axis_aclk,
		input wire  s00_axis_aresetn,
		output wire  s00_axis_tready,
		input wire [C_S00_AXIS_TDATA_WIDTH-1 : 0] s00_axis_tdata,
		input wire [(C_S00_AXIS_TDATA_WIDTH/8)-1 : 0] s00_axis_tstrb,
		input wire  s00_axis_tlast,
		input wire  s00_axis_tvalid
	);
// Instantiation of Axi Bus Interface S00_AXIS
	dac_v1_0_S00_AXIS # ( 
		.C_S_AXIS_TDATA_WIDTH(C_S00_AXIS_TDATA_WIDTH)
	) dac_v1_0_S00_AXIS_inst (
		.S_AXIS_ACLK(s00_axis_aclk),
		.S_AXIS_ARESETN(s00_axis_aresetn),
		//.S_AXIS_TREADY(s00_axis_tready),
		//.S_AXIS_TDATA(s00_axis_tdata),
		.S_AXIS_TSTRB(s00_axis_tstrb),
		.S_AXIS_TLAST(s00_axis_tlast)
		//.S_AXIS_TVALID(s00_axis_tvalid)
	);

	// Add user logic here
DAC_wrapper #(
    .WIDTH(32),  
    .DATA_WIDTH(32)    
)dac(
    .clk(s00_axis_aclk),
    .reset_n(s00_axis_aresetn),
    

    .JB1(JB1), 
    .JB2(JB2),
    .JB3(JB3),
    .JB4(JB4),
    . m_axis_tdata(s00_axis_tdata),
    . m_axis_tvalid(s00_axis_tvalid),
    .m_axis_tready(s00_axis_tready),
    .ila_dat(ila_dat),
    .ila_tready(ila_tready),
    .ila_tvalid(ila_tvalid)
    );
	// User logic ends

	endmodule
