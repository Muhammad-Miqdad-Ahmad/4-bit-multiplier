// full_adder.v
// 1-bit full adder: sum = a XOR b XOR Cin, carry = majority(a, b, Cin)
module full_adder (
    input  a,
    input  b,
    input  Cin,
    output sum,
    output carry
);
    assign sum   = (a ^ b) ^ Cin;
    assign carry = (a & b) | ((a ^ b) & Cin);
endmodule
