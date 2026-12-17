`timescale 1ns / 1ps

module write_pointer(
    input wr_clk, rst_n,wr_enb,
    output reg full,
    output [3:0] wr_addr,
    output [4:0] wr_gray,
    input [4:0] rd_gray_sync
    );
    reg [4:0] wr_ptr;
    reg [4:0] wr_ptr_next;
    wire [4:0] wr_gray_next;
    assign wr_addr = wr_ptr [3:0];
    wire [4:0] full_compare;
    wire full_next;
    
    assign full_compare = {~rd_gray_sync[4:3], rd_gray_sync[2:0]};
    assign full_next = (wr_gray_next == full_compare);
    always @(posedge wr_clk or negedge rst_n) begin
    if (!rst_n) begin
        wr_ptr <= 5'b00000;
        full   <= 1'b0;
    end
    else begin
        wr_ptr <= wr_ptr_next;
        full   <= full_next;
    end
end
    bin2gray bg1 (
        .binary(wr_ptr),
        .gray(wr_gray)
    );
    bin2gray bg_next (
    .binary(wr_ptr_next),
    .gray(wr_gray_next)
    );
    always @(*) begin
    if (wr_enb && !full)
        wr_ptr_next = wr_ptr + 1'b1;
    else
        wr_ptr_next = wr_ptr;
end
endmodule
