module lab6(f, a, b, c, d);

    input a, b, c, d;
    output f;

    wire w1, w2, w3, w4, w5;

    nand(w1, a, a);
    nand(w2, b, b);
    
    //nand(w1, c, d);
    //or(w2, c, d);
    //nor(w3, c, d);
    //and(w4, c, d);

    mux_74153 mux(f, {c, d}, {b, w1, w1, w2});

endmodule
