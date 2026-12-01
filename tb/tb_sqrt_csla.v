`timescale 1ns/1ps
module tb_sqrt_csla;
    reg         clk;
    reg         rst;
    reg  [15:0] a, b;
    reg         cin;
    wire [15:0] sum_bec, sum_reg;
    wire        cout_bec, cout_reg;
    integer     i, errors;
    reg  [16:0] expected;

    sqrt_csla_16bit_bec dut_bec (
        .clk(clk), .rst(rst), .a(a), .b(b), .cin(cin),
        .sum(sum_bec), .cout(cout_bec)
    );

    sqrt_csla_16bit_regular dut_reg (
        .clk(clk), .rst(rst), .a(a), .b(b), .cin(cin),
        .sum(sum_reg), .cout(cout_reg)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    task check_vec;
        input [15:0] ta;
        input [15:0] tb_b;
        input        tcin;
        begin
            @(negedge clk);
            a = ta; b = tb_b; cin = tcin;
            @(posedge clk);
            @(posedge clk);
            #1;
            expected = ta + tb_b + tcin;
            if ({cout_bec, sum_bec} !== expected || {cout_reg, sum_reg} !== expected) begin
                $display("FAIL: a=%h b=%h cin=%b | exp=%h | bec=%h | reg=%h",
                         ta, tb_b, tcin, expected, {cout_bec, sum_bec}, {cout_reg, sum_reg});
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_sqrt_csla);
        errors = 0;
        rst = 1; a = 0; b = 0; cin = 0;
        repeat (3) @(posedge clk);
        @(negedge clk);
        rst = 0;

        // Corner cases
        check_vec(16'h0000, 16'h0000, 1'b0);
        check_vec(16'h0000, 16'h0000, 1'b1);
        check_vec(16'hFFFF, 16'hFFFF, 1'b1);
        check_vec(16'hFFFF, 16'h0001, 1'b0);
        check_vec(16'h7FFF, 16'h0001, 1'b0);
        check_vec(16'hAAAA, 16'h5555, 1'b1);
        check_vec(16'h5555, 16'hAAAA, 1'b0);
        check_vec(16'h00FF, 16'h0001, 1'b0);
        check_vec(16'h0FFF, 16'h0001, 1'b1);

        // Random vectors
        for (i = 0; i < 500; i = i + 1)
            check_vec($random, $random, $random);

        if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("TESTS FAILED: %0d errors", errors);
        $finish;
    end
endmodule
