`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.06.2026 18:26:55
// Design Name: 
// Module Name: fifo_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns / 1ps

module fifo_tb;

reg clk;
reg reset;
reg wr_en;
reg rd_en;
reg [7:0] data_in;

wire [7:0] data_out;
wire full;
wire empty;

fifo uut(
    .clk(clk),
    .reset(reset),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    reset = 1;
    wr_en = 0;
    rd_en = 0;
    data_in = 0;

    #10;
    reset = 0;

    //--------------------------------
    // Write AA
    //--------------------------------
    data_in = 8'hAA;
    wr_en = 1;
    #10;
    wr_en = 0;

    //--------------------------------
    // Write 55
    //--------------------------------
    #10;
    data_in = 8'h55;
    wr_en = 1;
    #10;
    wr_en = 0;

    //--------------------------------
    // Write CC
    //--------------------------------
    #10;
    data_in = 8'hCC;
    wr_en = 1;
    #10;
    wr_en = 0;

    //--------------------------------
    // Read AA
    //--------------------------------
    #20;
    rd_en = 1;
    #10;
    rd_en = 0;

    //--------------------------------
    // Read 55
    //--------------------------------
    #20;
    rd_en = 1;
    #10;
    rd_en = 0;

    //--------------------------------
    // Read CC
    //--------------------------------
    #20;
    rd_en = 1;
    #10;
    rd_en = 0;

    #30;

    $finish;
end

endmodule
