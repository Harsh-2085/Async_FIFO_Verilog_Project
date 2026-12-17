`timescale 1ns / 1ps

module async_fifo_top(
    input wr_clk,
    input rd_clk,
    input rst_n,

    input wr_enb,
    input rd_enb,

    input [7:0] wr_data,

    output [7:0] rd_data,
    output full,
    output empty
);

// Gray pointers
wire [4:0] wr_gray;
wire [4:0] rd_gray;

// Synchronized Gray pointers
wire [4:0] wr_gray_sync;
wire [4:0] rd_gray_sync;

// RAM addresses
wire [3:0] wr_addr;
wire [3:0] rd_addr;

write_pointer wp1 (
    .wr_clk(wr_clk),
    .rst_n(rst_n),
    .wr_enb(wr_enb),
    .rd_gray_sync(rd_gray_sync),
    .full(full),
    .wr_addr(wr_addr),
    .wr_gray(wr_gray)
);

read_pointer rp1 (
    .rd_clk(rd_clk),
    .rst_n(rst_n),
    .rd_enb(rd_enb),
    .wr_gray_sync(wr_gray_sync),
    .empty(empty),
    .rd_addr(rd_addr),
    .rd_gray(rd_gray)
);

synchronizer sync_wr (
    .clk(rd_clk),
    .rst_n(rst_n),
    .async_in(wr_gray),
    .sync_out(wr_gray_sync)
);

synchronizer sync_rd (
    .clk(wr_clk),
    .rst_n(rst_n),
    .async_in(rd_gray),
    .sync_out(rd_gray_sync)
);

fifo_memory mem1 (
    .wr_clk(wr_clk),
    .rd_clk(rd_clk),
    .wr_enb(wr_enb && !full),
    .rd_enb(rd_enb && !empty),
    .wr_addr(wr_addr),
    .rd_addr(rd_addr),
    .data_in(wr_data),
    .data_out(rd_data)
);

endmodule