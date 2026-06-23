// half_adder.v
// 1-bit half adder: sum = a XOR b, carry = a AND b
module half_adder (
    input  a,
    input  b,
    output sum,
    output carry
);
    assign sum   = a ^ b;
    assign carry = a & b;
endmodule
