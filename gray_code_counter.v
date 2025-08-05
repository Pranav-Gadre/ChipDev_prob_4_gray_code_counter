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



module gray_code_counter #(
    parameter DATA_WIDTH = 4
    ) (
    input  wire clk,
    input  wire resetn,
    output wire [DATA_WIDTH-1:0] out
    );

reg [DATA_WIDTH-1:0] out_bin;

always @ (posedge clk) begin 
    if (!resetn) begin 
        out_bin <= 'b0;
    end else begin 
        out_bin <= out_bin + 1'b1;
    end 
end 

generate 
if (DATA_WIDTH > 1) begin 
    assign out = out_bin ^ {1'b0, out_bin[DATA_WIDTH-1:1]};
end else begin 
    assign out = out_bin ^ 1'b0;
end 
endgenerate


endmodule