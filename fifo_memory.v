`timescale 1ns / 1ps

module fifo_memory(
    input wr_clk, rd_clk, wr_enb, rd_enb,
    input [3:0] wr_addr, rd_addr,
    input [7:0] data_in,
    output reg [7:0] data_out
    );
    reg [7:0] mem [0:15];
    
     // Write operation
    always@ (posedge wr_clk) begin
            if(wr_enb) begin
                mem[wr_addr] <= data_in;
            end
    end
     // Read operation
    always@ (posedge rd_clk) begin
            if(rd_enb) begin
               data_out  <= mem[rd_addr];
            end
    end
    
endmodule
