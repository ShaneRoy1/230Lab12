module top(
    input sw, // w
    output [9:0] led, // see IO table
    input btnC, // clk
    input btnU // reset
);

    // Hook up binary and one-hot state machines
    onehot onehotFSM(
        .w(sw),
        .reset(btnU),
        .clk(btnC),
        .z(led[0]),
        .currentState(led[6:2])
    );
    
    binary binaryFSM(
        .w(sw),
        .reset(btnU),
        .clk(btnC),
        .z(led[1]),
        .currentState(led[9:7])
    );

endmodule