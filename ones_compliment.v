module ones_compliment (    
    input [3:0] A,
    input [3:0] B,
    output [3:0] Y
);
    wire c0, c1, c2, carry_out;
    wire [3:0] temp_sum;
    
    full_adder fa0(A[0], B[0], 1'b0, temp_sum[0], c0);
    full_adder fa1(A[1], B[1], c0,   temp_sum[1], c1);
    full_adder fa2(A[2], B[2], c1,   temp_sum[2], c2);
    full_adder fa3(A[3], B[3], c2,   temp_sum[3], carry_out);

    assign Y = temp_sum + carry_out;

endmodule