`default_nettype none     // Disable implicit nets. Reduces some types of bugs.
module top_module( 
    input wire [15:0] in,
    output wire [7:0] out_hi,
    output wire [7:0] out_lo );
    
    assign out_hi = in[15:8];
    assign out_lo = in[7:0];

endmodule

// Vectors: type [hi:lo] name; width = |hi-lo|+1. Match slice dir (no b[3:0] if [0:7]).
// `default_nettype none stops 1-bit implicit-wire truncation bugs.
// Packed [before name] = 1 word (math OK); unpacked [after] = slots (mem[i]).
// Mismatched assign: zero-ext or MSB-truncate. w[3:0] = b[0:3] maps 3..0<-0..3.