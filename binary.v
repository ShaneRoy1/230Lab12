module binary(
    input w, reset, clk,
    output z,
    output [2:0] currentState
);

// init = A = 000, B = 001, C = 010, D = 011, E = 100
//wire [2:0] currentState;
wire [2:0] nextState;

dff dff0(
    .Default(1'b0),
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

assign nextState[0] = ~currentState[1] & ~currentState[0] & ~w | currentState[1] & currentState[0] & ~w | ~currentState[1] & currentState[0] & w | ~currentState[0] & w & ~currentState[2];
assign nextState[1] = ~currentState[1] & currentState[0] | currentState[1] & ~currentState[0] | ~currentState[1] & ~currentState[2] & w;
assign nextState[2] = w & currentState[2] | currentState[1] & currentState[0] & w;

assign z = currentState[2] | currentState[1] & ~ currentState[0];

endmodule 