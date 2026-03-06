module top( 
    input [9:0] sw,
    output [13:0] led 
);

    half_sub hf(
        .A(sw[0]),
        .B(sw[1]),
        .Y(led[0]),
        .Borrow(led[1])
    );
    
    ones_compliment onecompliment (
        .A(sw[5:2]),   
        .B(sw[9:6]),   
        .Y(led[5:2])   
    );
     
    twos_compliment twoscompliment(
        .in(sw[9:2]),
        .out(led[13:7])
    );
endmodule
    
    