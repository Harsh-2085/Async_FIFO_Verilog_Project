
`timescale 1ns / 1ps

module async_fifo_tb();

    reg wr_clk;
    reg rd_clk;
    reg rst_n;

    reg wr_enb;
    reg rd_enb;

    reg [7:0] wr_data;
    reg [7:0] expected_data;

    wire [7:0] rd_data;
    wire full;
    wire empty;

    integer j;
    integer errors;

    // DUT
    async_fifo_top dut (
        .wr_clk(wr_clk),
        .rd_clk(rd_clk),
        .rst_n(rst_n),
        .wr_enb(wr_enb),
        .rd_enb(rd_enb),
        .wr_data(wr_data),
        .rd_data(rd_data),
        .full(full),
        .empty(empty)
    );

    // Write clock: 100 MHz
    initial wr_clk = 0;
    always #5 wr_clk = ~wr_clk;

    // Read clock: 50 MHz
    initial rd_clk = 0;
    always #10 rd_clk = ~rd_clk;

    initial begin
        rst_n   = 0;
        wr_enb  = 0;
        rd_enb  = 0;
        wr_data = 0;
        expected_data = 0;
        errors = 0;

        // Reset
        #25;
        rst_n = 1;

        // Write 4 words
        @(negedge wr_clk);
        wr_enb = 1;
        wr_data = 8'h11;

        @(negedge wr_clk);
        wr_data = 8'h22;

        @(negedge wr_clk);
        wr_data = 8'h33;

        @(negedge wr_clk);
        wr_data = 8'h44;

        @(negedge wr_clk);
        wr_enb = 0;

        // Wait for pointer synchronization
        #40;

        // Wait until FIFO is not empty
        wait (empty == 0);

        // Enable read
        @(negedge rd_clk);
        rd_enb = 1;

        // Read and check 4 words
        for (j = 0; j < 4; j = j + 1) begin

            @(posedge rd_clk);
            #1;

            case (j)
                0: expected_data = 8'h11;
                1: expected_data = 8'h22;
                2: expected_data = 8'h33;
                3: expected_data = 8'h44;
            endcase

            if (rd_data == expected_data) begin
                $display("PASS: Expected=%h Received=%h",
                         expected_data, rd_data);
            end
            else begin
                $display("FAIL: Expected=%h Received=%h",
                         expected_data, rd_data);
                errors = errors + 1;
            end
        end

        @(negedge rd_clk);
        rd_enb = 0;

        #30;

        if (errors == 0)
            $display("TEST PASSED");
        else
            $display("TEST FAILED: %0d errors", errors);

        $finish;
    end

endmodule
