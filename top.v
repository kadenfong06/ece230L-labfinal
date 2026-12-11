module top
(
    input clk,           // 100 MHz
    input btnC,          // reset
    input [15:0] sw,     // switches
    output [15:0] led,   //LEDs
    output [3:0] an,     //Outputs for 7-segment display
    output [6:0] seg     //Outputs for 7-segment display
);

wire [5:0] count;
wire [5:0] minutes;

/******** DO NOT MODIFY ********/
wire clk_1Hz;       //Generate Internal 1Hz Clock
wire btnC_1Hz;     //Stretch load signal

//If running simulation, output clock frequency is 100MHz, else 1Hz
`ifndef SYNTHESIS
    assign clk_1Hz = clk;
`else
    clk_div #(.INPUT_FREQ(100_000_000), .OUTPUT_FREQ(1)) clk_div_1Hz
    (.iclk(clk) , .rst(btnC) , .oclk(clk_1Hz));
`endif

// Check stopwatch/timer frequency
initial begin
`ifndef SYNTHESIS
    $display("Stopwatch/Timer Frequency set to 100MHz");
`else
    $display("Stopwatch/Timer Frequency set to 1Hz");
`endif
end

//Seven Segment Display Interface
seven_segment_inf seven_segment_inf_inst (
    .clk(clk),
    .rst(btnC),
    .count(count),
    .minutes(minutes),
    .anode(an),
    .segs(seg)
);
/********************************/

// Control signals
wire mode   = sw[0];        // 0 = stopwatch, 1 = timer
wire run    = sw[1];        // 0 = pause, 1 = run
wire load   = sw[2];        // 1 = load timer, 0 = normal operation
wire [5:0] load_value = sw[15:10];  //Set Timer Seconds
wire [5:0] load_minutes = sw[8:3];  //Set Timer Minutes

wire [5:0] stopwatch_state;
wire [5:0] timer_state;
wire [5:0] stopwatch_minutes;
wire [5:0] timer_minutes;

wire stopwatch_en;
wire timer_en;
wire stopwatch_carry;
wire timer_borrow;

assign stopwatch_en = ~mode & run;
assign timer_en = mode & run;

//Increment minutes when stopwatch seconds reach 59
assign stopwatch_carry = stopwatch_en & 
                         (stopwatch_state == 6'd59);

//Decrement minutes when timer seconds reach 0
assign timer_borrow = timer_en & ~load &
                      (timer_state == 6'd0) &
                      (timer_minutes != 6'd0);

//Select which counter is displayed
assign count = mode ? timer_state : stopwatch_state;
assign minutes = mode ? timer_minutes : stopwatch_minutes;


//Stopwatch Module Instance
//Use "clk_1Hz" as clock signal to stopwatch and timer modules
stopwatch stopwatch_inst (
    .clk(clk_1Hz),
    .rst(btnC),
    .en(stopwatch_en),
    .state(stopwatch_state)
);

//Stopwatch Minutes Module Instance
stopwatch stopwatch_minutes_inst (
    .clk(clk_1Hz),
    .rst(btnC),
    .en(stopwatch_carry),
    .state(stopwatch_minutes)
);

//Timer Module Instance
//Use "clk_1Hz" as clock signal to stopwatch and timer modules
timer timer_inst (
    .clk(clk_1Hz),
    .rst(btnC),
    .en(timer_en),
    .load(load | timer_borrow),
    .load_value(load ? load_value : 6'd59),
    .state(timer_state)
);

//Timer Minutes Module Instance
timer timer_minutes_inst (
    .clk(clk_1Hz),
    .rst(btnC),
    .en(timer_borrow),
    .load(load),
    .load_value(load_minutes),
    .state(timer_minutes)
);

assign led[8:3] = stopwatch_state;
assign led[15:10] = timer_state;

endmodule