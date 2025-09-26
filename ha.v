module ha(s, c, a, b);

    input a, b;
    output s, c;

    xor(s, a, b);
    and(c, a, b);

endmodule

module ha_tb;

    reg a, b;
    wire s, c;

    ha ha1(s, c, a, b);

    initial
    begin
        $display("a  b  s  c");
        $monitor(a, "  ", b, "  ", s, "  ", c);
        a = 0; b = 0;
        #10 b=1;
        #10 a=1; b=0;
        #10 b=1;
    end

endmodule
