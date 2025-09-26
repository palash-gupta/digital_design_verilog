module four_io_tb;

    reg a, b, c, d;
    wire w, x, y, z;

    lab5 m(w, x, y, z, a, b, c, d);

    initial
    begin
        $display("A  B  C  D  |  W  X  Y  Z");
        $monitor(a, "  ", b, "  ", c, "  ", d, "  |  ", w, "  ", x, "  ", y, "  ", z);
        a=0;b=0;c=0;d=0;
        #10 d=1;
        #10 c=1; d=0;
        #10 d=1;
        #10 b=1; c=0; d=0;
        #10 d=1;
        #10 c=1; d=0;
        #10 d=1;
        #10 a=1; b=0; c=0; d=0;
        #10 d=1;
        #10 c=1; d=0;
        #10 d=1;
        #10 b=1; c=0; d=0;
        #10 d=1;
        #10 c=1; d=0;
        #10 d=1;
    end

endmodule
