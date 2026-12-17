`timescale 1ns / 1ps


module synchronizer(
    input clk, rst_n,
    input [4:0] async_in,
    output reg [4:0] sync_out
    );
    reg [4:0] sync1;
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n)begin
            sync_out<= 5'b00000;
            sync1<= 5'b00000; 
        end
        else  begin
            sync1    <= async_in;
            sync_out <= sync1;
        end
    
    end
endmodule
