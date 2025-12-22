module Simon(
    input pclk,
    input rst,
    input [3:0] pattern,
    input level,
    output [2:0] mode_leds,
    output [3:0] pattern_leds
);

    wire j_clr, j_inc;
    wire i_clr, i_inc;
    wire level_en;
    wire w_en;
    wire dir;
    wire is_legal, correct, j_equals_i;

    SimonControl control (
        .clk(pclk),
        .rst(rst),
        .is_legal(is_legal),
        .correct(correct),
        .j_equals_i(j_equals_i),
        .j_clr(j_clr),
        .j_inc(j_inc),
        .i_clr(i_clr),
        .i_inc(i_inc),
        .level_en(level_en),
        .w_en(w_en),
        .dir(dir),
        .mode_leds(mode_leds)
    );

    SimonDatapath datapath (
        .clk(pclk),
        .rst(rst),
        .pattern(pattern),
        .level(level),
        .j_clr(j_clr),
        .j_inc(j_inc),
        .i_clr(i_clr),
        .i_inc(i_inc),
        .level_en(level_en),
        .w_en(w_en),
        .dir(dir),
        .is_legal(is_legal),
        .correct(correct),
        .j_equals_i(j_equals_i),
        .pattern_leds(pattern_leds)
    );

endmodule
