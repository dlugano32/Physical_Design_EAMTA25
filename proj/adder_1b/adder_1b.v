module adder_1b (
    output sum,
    output C_out,

    input A,
    input B,
    input C_in
);

assign {C_out, sum} = A + B + C_in;


endmodule