module lab5(s3, s2, s1, s0, a, b, c, d);

    input a, b, c, d;
    output s3, s2, s1, s0;

    wire w1, w2, w3, w4, w5;

    // S2
    not(w1, d);
    or(w2, w1, c);
    and(w3, w2, b);
    or(s2, w3, a);

    // S3
    or(w4, d, c);
    and(w5, w4, b);
    or(s3, w5, a);

endmodule
