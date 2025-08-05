`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/04/2025 03:30:33 PM
// Design Name: 
// Module Name: 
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

`include "gray_code_counter.v"


module gray_code_counter_tb ();
    parameter DATA_WIDTH = 4;
    
    wire clk,
         resetn;
    wire [DATA_WIDTH-1:0] out;
    
    gray_code_counter #(.DATA_WIDTH(DATA_WIDTH))
    gcc (
    .clk    (clk    ),
    .resetn (resetn ),
    .out    (out    )
    );
    
    initial assume (!resetn);
    
    property sync_resetn;
        @(posedge clk) 
        !resetn |=> (out == 'b0);
    endproperty
    
    property no_async_resetn;
        @(posedge clk) 
        !resetn |-> (out != 'b0);
    endproperty
    
    assert property (sync_resetn);
    assert property (no_async_resetn);

endmodule