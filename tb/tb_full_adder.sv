`timescale 1ns/1ps

module tb_full_adder;

    logic a, b, cin;
    logic sum, cout;

    int errors = 0;

    // Instantiate DUT
    full_adder dut (
        .a    (a),
        .b    (b),
        .cin  (cin),
        .sum  (sum),
        .cout (cout)
    );

    initial begin
        // Enable VCD waveform dump
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_full_adder);

        $display("Starting Full Adder exhaustive test...");
        $display("  a b cin | sum cout | exp_sum exp_cout | status");
        $display("----------+----------+------------------+-------");

        for (int i = 0; i < 8; i++) begin
            logic [1:0] expected;
            {a, b, cin} = i[2:0];
            #10;

            expected = a + b + cin;

            if ({cout, sum} !== expected) begin
                $display("  %0b %0b  %0b  |  %0b    %0b  |    %0b       %0b     | FAIL",
                         a, b, cin, sum, cout, expected[0], expected[1]);
                errors++;
            end else begin
                $display("  %0b %0b  %0b  |  %0b    %0b  |    %0b       %0b     | PASS",
                         a, b, cin, sum, cout, expected[0], expected[1]);
            end
        end

        $display("------------------------------------------------");
        if (errors == 0) begin
            $display("ALL 8 TESTS PASSED!");
            $finish;
        end else begin
            $fatal(1, "FAILED: %0d out of 8 test cases failed.", errors);
        end
    end

endmodule
