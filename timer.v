//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);

    wire [5:0] decremented;
    wire [5:0] next_state;
    wire zero_count;
    
    assign decremented[0] = ~state[0];
    assign decremented[1] = state[1] ^ ~state[0];
    assign decremented[2] = state[2] ^ (~state[0] & ~state[1]);
    assign decremented[3] = state[3] ^ (~state[0] & ~state[1] & ~state[2]);
    assign decremented[4] = state[4] ^ (~state[0] & ~state[1] & ~state[2] & ~state[3]);
    assign decremented[5] = state[5] ^ (~state[0] & ~state[1] & ~state[2] & ~state[3] & ~state[4]);
                            
    assign zero_count = (state == 6'd0);
    
    assign next_state = load ? load_value : (en & ~zero_count) ? decremented : state;
    
    d_flip_flop dff0 (
        .clk(clk),
        .rst(rst),
        .d(next_state[0]),
        .q(state[0])
    );
    
    d_flip_flop dff1 (
        .clk(clk),
        .rst(rst),
        .d(next_state[1]),
        .q(state[1])
    );
    
    d_flip_flop dff2 (
        .clk(clk),
        .rst(rst),
        .d(next_state[2]),
        .q(state[2])
    );
    
    d_flip_flop dff3 (
        .clk(clk),
        .rst(rst),
        .d(next_state[3]),
        .q(state[3])
    );
    
    d_flip_flop dff4 (
        .clk(clk),
        .rst(rst),
        .d(next_state[4]),
        .q(state[4])
    );
    
    d_flip_flop dff5 (
        .clk(clk),
        .rst(rst),
        .d(next_state[5]),
        .q(state[5])
    );

endmodule