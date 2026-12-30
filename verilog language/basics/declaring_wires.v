`default_nettype none
module top_module(
    input a,
    input b,
    input c,
    input d,
    output out,
    output out_n   ); 
    
    // declare wires
    wire one, two, three;
    // assign wires
    assign one = a & b;
    assign two = c & d;
    assign three = one | two;
    
    // assign outputs
    assign out = three;
    assign out_n = ~three;

endmodule
