`timescale 1ns / 1ps


module read_pointer(
    input rd_clk,
    input rst_n,
    input rd_enb,
    input [4:0] wr_gray_sync,

    output reg empty,
    output [3:0] rd_addr,
    output [4:0] rd_gray
    );
     reg [4:0] rd_ptr;
     reg [4:0] rd_ptr_next;
     wire [4:0] rd_gray_next;
     wire [4:0] empty_compare;
     wire empty_next;
     assign empty_next = (rd_gray_next == wr_gray_sync);
     assign rd_addr = rd_ptr[3:0];
     
     always @(*) begin
         if (rd_enb && !empty)
            rd_ptr_next = rd_ptr + 1'b1;
         else
            rd_ptr_next = rd_ptr;
     end
     
     always @(posedge rd_clk or negedge rst_n) begin
    if (!rst_n) begin
        rd_ptr <= 5'b00000;
        empty  <= 1'b1;
    end
    else begin
        rd_ptr <= rd_ptr_next;
        empty  <= empty_next;
    end
end
     
     // Current read pointer to Gray
bin2gray bg1 (
    .binary(rd_ptr),
    .gray(rd_gray)
);

// Next read pointer to Gray
bin2gray bg_next (
    .binary(rd_ptr_next),
    .gray(rd_gray_next)
);
     
endmodule
