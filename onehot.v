module onehot(
    input w, reset, clk,
    output z,
    output [4:0] currentState
);

// init = A = 00001, B = 00010, C = 00100, D = 01000, E = 10000
//wire [4:0] currentState;
wire [4:0] nextState;

dff dff0(
    .Default(1'b1),
    .D(nextState[0]),
    .clk(clk),
    .reset(reset),
    .Q(currentState[0])
);

dff dff1(
    .Default(1'b0),
    .D(nextState[1]),
    .clk(clk),
    .reset(reset),
    .Q(currentState[1])
);

dff dff2(
    .Default(1'b0),
    .D(nextState[2]),
    .clk(clk),
    .reset(reset),
    .Q(currentState[2])
);

dff dff3(
    .Default(1'b0),
    .D(nextState[3]),
    .clk(clk),
    .reset(reset),
    .Q(currentState[3])
);

dff dff4(
    .Default(1'b0),
    .D(nextState[4]),
    .clk(clk),
    .reset(reset),
    .Q(currentState[4])
);

assign nextState[0] = 1'b0;
assign nextState[1] = ~w & (currentState[0] | currentState[3] | currentState[4]);
assign nextState[2] = ~w & (currentState[1] | currentState[2]);
assign nextState[3] = w & (currentState[0] | currentState[1] | currentState[2]);
assign nextState[4] = w & (currentState[3] | currentState[4]);

assign z = (currentState[2] | currentState[4]) & (~currentState[0] | ~currentState[1] | ~currentState[3]);

endmodule 