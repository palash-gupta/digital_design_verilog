module mux_74153(y, s, c);

    input [1:0] s;
    input [3:0] c;
    output  reg y;

    always @(*) begin
        case (s)
            2'b00: y = c[0];
            2'b01: y = c[1];
            2'b10: y = c[2];
            2'b11: y = c[3];
            default: y = 1'b0;
        endcase
    end

endmodule
