module twos_compliment(
    input  [7:0] in,     
    output [7:0] out     
);
    wire [7:0] ones_complement;
    wire c0, c1, c2, c3, c4, c5, c6, c7;

    assign ones_complement = ~in;

    full_adder fa0(ones_complement[0], 1'b1, 1'b0, out[0], c0);
    full_adder fa1(ones_complement[1], 1'b0, c0,   out[1], c1);
    full_adder fa2(ones_complement[2], 1'b0, c1,   out[2], c2);
    full_adder fa3(ones_complement[3], 1'b0, c2,   out[3], c3);
    full_adder fa4(ones_complement[4], 1'b0, c3,   out[4], c4);
    full_adder fa5(ones_complement[5], 1'b0, c4,   out[5], c5);
    full_adder fa6(ones_complement[6], 1'b0, c5,   out[6], c6);
    full_adder fa7(ones_complement[7], 1'b0, c6,   out[7], c7);

endmodule