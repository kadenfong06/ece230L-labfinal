//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);

    wire [5:0] incremented;
    wire [5:0] next_state;
    wire [5:0] carry;
    wire terminal_count;
    
    full_adder fa0 (
        .a(state[0]),
        .b(en),
        .cin(1'b0),
        .sum(incremented[0]),
        .cout(carry[0])
    );
    
    full_adder fa1 (
        .a(state[1]),
        .b(1'b0),
        .cin(carry[0]),
        .sum(incremented[1]),
        .cout(carry[1])
    );
    
    full_adder fa2 (
        .a(state[2]),
        .b(1'b0),
        .cin(carry[1]),
        .sum(incremented[2]),
        .cout(carry[2])
    );
    
    full_adder fa3 (
        .a(state[3]),
        .b(1'b0),
        .cin(carry[2]),
        .sum(incremented[3]),
        .cout(carry[3])
    );
    
    full_adder fa4 (
        .a(state[4]),
        .b(1'b0),
        .cin(carry[3]),
        .sum(incremented[4]),
        .cout(carry[4])
    );
    
    full_adder fa5 (
        .a(state[5]),
        .b(1'b0),
        .cin(carry[4]),
        .sum(incremented[5]),
        .cout(carry[5])
    );
    
    assign terminal_count = (state == 6'd59);
    
    assign next_state = (terminal_count & en) ? 6'd0 : incremented;
    
    d_flip_flop dff0 (
        .clk(clk),
        .rst(rst),
        .d(next_state[0]),
        .q(state[0])
    );
    
    d_flip_flop df1 (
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




