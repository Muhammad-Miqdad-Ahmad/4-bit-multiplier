// testbench.v
// Self-checking testbench for the 4-bit array multiplier.
// Drives a set of A*B vectors, compares P against the expected
// product, and dumps waveforms to testbench.vcd for GTKWave.
`include "../rtl/multiplier_4bit.v"

module test;
    reg  [3:0] a;
    reg  [3:0] b;
    wire [7:0] p;
    integer    errors = 0;

    multiplier_4bit dut (.A(a), .B(b), .P(p));

    // Apply one vector and check the result
    task check;
        input [3:0] ta;
        input [3:0] tb;
        begin
            a = ta; b = tb; #10;
            if (p !== (ta * tb)) begin
                $display("FAIL: %0d * %0d = %0d (expected %0d)", ta, tb, p, ta * tb);
                errors = errors + 1;
            end else begin
                $display("PASS: %0d * %0d = %0d", ta, tb, p);
            end
        end
    endtask

    initial begin
        $dumpfile("testbench.vcd");
        $dumpvars(0, test);

        check(4'd11, 4'd9);   // 99
        check(4'd15, 4'd15);  // 225 (max)
        check(4'd0,  4'd7);   // 0
        check(4'd1,  4'd13);  // 13
        check(4'd6,  4'd6);   // 36
        check(4'd8,  4'd2);   // 16

        if (errors == 0) $display("\nAll tests passed.");
        else             $display("\n%0d test(s) failed.", errors);
        $finish;
    end
endmodule
