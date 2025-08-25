
`timescale 1 ns / 1 ps

	module adc_v1_0 #
	(
		// Users to add parameters here

		// User parameters ends
		// Do not modify the parameters beyond this line


		// Parameters of Axi Master Bus Interface M01_AXIS
		parameter integer C_M01_AXIS_TDATA_WIDTH	= 32,
		parameter integer C_M01_AXIS_START_COUNT	= 32
	)
	(
		// Users to add ports here
        input wire JA1,
        output wire JA2,
        output wire JA3,
        output wire JA4,
        input wire JA7,
		// User ports ends
		// Do not modify the ports beyond this line


		// Ports of Axi Master Bus Interface M01_AXIS
		input wire  m01_axis_aclk,
		input wire  m01_axis_aresetn,
		output wire  m01_axis_tvalid,
		output wire [C_M01_AXIS_TDATA_WIDTH-1 : 0] m01_axis_tdata,
		output wire [(C_M01_AXIS_TDATA_WIDTH/8)-1 : 0] m01_axis_tstrb,
		output wire  m01_axis_tlast,
		input wire  m01_axis_tready
	);
// Instantiation of Axi Bus Interface M01_AXIS
	adc_v1_0_M01_AXIS # ( 
		.C_M_AXIS_TDATA_WIDTH(C_M01_AXIS_TDATA_WIDTH),
		.C_M_START_COUNT(C_M01_AXIS_START_COUNT)
	) adc_v1_0_M01_AXIS_inst (
		.M_AXIS_ACLK(m01_axis_aclk),
		.M_AXIS_ARESETN(m01_axis_aresetn),
		//.M_AXIS_TVALID(m01_axis_tvalid),
		//.M_AXIS_TDATA(m01_axis_tdata),
		.M_AXIS_TSTRB(m01_axis_tstrb),
		.M_AXIS_TLAST(m01_axis_tlast)
		//.M_AXIS_TREADY(m01_axis_tready)
	);

	// Add user logic here
	wire rst;
	assign rst= ~m01_axis_aresetn;
temp_wrapper adc(
    
    .clk(m01_axis_aclk),
    .rst(rst),
    .JA1(JA1),
    .JA2(JA2),
    .JA3(JA3),
    .JA4(JA4),
    .JA7(JA7),
    .s_axis_tdata(m01_axis_tdata),
    .s_axis_tvalid(m01_axis_tvalid),
    .s_axis_tready(m01_axis_tready)
    );
	// User logic ends

	endmodule
