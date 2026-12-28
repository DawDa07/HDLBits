module top_module( 
    input a,b,c,
    output w,x,y,z );

    // The assign statments run in parallel
    // the output will be the same no matter the order of assignment
    assign w = a;
    assign x = b;
    assign y = b;
    assign z = c;
endmodule
