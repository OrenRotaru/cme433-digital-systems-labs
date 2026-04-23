`timescale 1ns/1ps

module cache_tb;

    // DUT interface
    reg clk;
    reg [7:0] data;
    reg [4:0] rdoffset;
    reg [4:0] wroffset;
    reg wren;
    wire [7:0] q;

    // Instantiate the DUT
    cache dut (
        .clk(clk),
        .data(data),
        .rdoffset(rdoffset),
        .wroffset(wroffset),
        .wren(wren),
        .q(q)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    integer pass_count = 0;
    integer fail_count = 0;

    task do_write(input [4:0] addr, input [7:0] value);
    begin
        @(posedge clk);
        wren = 1'b1;
        wroffset = addr;
        data = value;
        @(posedge clk);
        wren = 1'b0;
        $display("[%0t] WRITE: addr=%2d data=0x%02h", $time, addr, value);
    end
    endtask

    task do_read(input [4:0] addr, input [7:0] expected);
    begin
        @(posedge clk);
        wren = 1'b0;
        rdoffset = addr;

        $write("[%0t] READ : addr=%2d -> q=0x%02h (expected 0x%02h) ",
               $time, addr, q, expected);

        if (q === expected) begin
            $display("PASS");
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL");
            fail_count = fail_count + 1;
        end
    end
    endtask

    initial begin
        // Initialize
        data = 8'h00;
        wroffset = 5'd0;
        rdoffset = 5'd0;
        wren = 1'b0;

        $display("\n=== Cache Dual-Port RAM Verification ===\n");

        do_write(5'd0,  8'hAA);
        do_write(5'd5,  8'h55);
        do_write(5'd10, 8'h11);
        do_write(5'd20, 8'h22);
        do_write(5'd31, 8'hFF);

        do_read(5'd0,  8'hAA);
        do_read(5'd5,  8'h55);
        do_read(5'd10, 8'h11);
        do_read(5'd20, 8'h22);
        do_read(5'd31, 8'hFF);

        // 3. Overwrite and confirm update
        do_write(5'd0,  8'hCC);
        do_read(5'd0,   8'hCC);

        $display("\n=== Simulation Summary ===");
        $display("Total Tests : %0d", pass_count + fail_count);
        $display("Pass Count  : %0d", pass_count);
        $display("Fail Count  : %0d", fail_count);

        if (fail_count == 0)
            $display("\nStatus: PASS - All checks successful.\n");
        else
            $display("\nStatus: FAIL - Some mismatches detected.\n");

        #20;
        $finish;
    end

endmodule
