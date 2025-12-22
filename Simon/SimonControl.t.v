//===============================================================================
// Testbench Module for Simon Controller
//===============================================================================
`timescale 1ns/100ps

// Print an error message (MSG) if value ONE is not equal
// to value TWO.
`define ASSERT_EQ(ONE, TWO, MSG)               \
	begin                                      \
		if ((ONE) !== (TWO)) begin             \
			$display("\t[FAILURE]:%s", (MSG)); \
		end                                    \
	end #0

// Set the variable VAR to the value VALUE, printing a notification
// to the screen indicating the variable's update.
// The setting of the variable is preceeded and followed by
// a 1-timestep delay.
`define SET(VAR, VALUE) $display("Setting %s to %s...", "VAR", "VALUE"); #1; VAR = (VALUE); #1

// Cycle the clock up and then down, simulating
// a button press.
`define CLOCK $display("Pressing uclk..."); #1; clk = 1; #1; clk = 0; #1

module SimonControlTest;

	// Local Vars
	reg clk = 0;
	reg rst = 0;
	// More vars here...
	reg is_legal = 0;
    reg correct = 0;
    reg j_exceed = 0;
    reg i_exceed = 0;
    reg filled = 0;
    
    wire [2:0] mode_leds;
    wire [3:0] pattern_leds;
    wire size_clr, j_clr, i_clr;
    wire j_inc, i_inc;
    wire level_en, w_en;
    wire size_inc;
    
	// LED Light Parameters
	localparam LED_MODE_INPUT    = 3'b001;
	localparam LED_MODE_PLAYBACK = 3'b010;
	localparam LED_MODE_REPEAT   = 3'b100;
	localparam LED_MODE_DONE     = 3'b111;


	// Simon Control Module
	SimonControl ctrl(
		.clk (clk),
		.rst (rst),
		// More ports here...
        .is_legal(is_legal),
		.correct(correct),
		.j_exceed(j_exceed),
		.i_exceed(i_exceed),
		.filled(filled),
		.size_clr(size_clr),
		.size_inc(size_inc),
		.j_clr(j_clr),
		.j_inc(j_inc),
		.i_clr(i_clr),
		.i_inc(i_inc),
		.level_en(level_en),
		.w_en(w_en),
		.mode_leds(mode_leds)
		//.pattern_leds(pattern_leds)
	);

// Main Test Logic
	initial begin

		// RESET -->  INPUT
		`SET(rst, 1);
		`CLOCK;
		`SET(rst, 0);
		`CLOCK;

		`ASSERT_EQ(mode_leds, LED_MODE_INPUT, "After reset, should be in INPUT mode");

		// INPUT --> PLAYBACK (legal pattern entered)
		`SET(is_legal, 1);
		`SET(clk, 1);
		`CLOCK;
		`SET(clk, 0);
		`SET(is_legal, 0);

		`ASSERT_EQ(mode_leds, LED_MODE_PLAYBACK, "Legal input transitions to PLAYBACK mode");

		// PLAYBACK → REPEAT (after seq fully played)
		`SET(j_exceed, 1);
		`SET(clk, 1);
		`CLOCK;
		`SET(clk, 0);
		`SET(j_exceed, 0);

		`ASSERT_EQ(mode_leds, LED_MODE_REPEAT, "After playback done, transitions to REPEAT mode");

		// REPEAT --> DONE
		`SET(j_exceed, 1);
		`SET(clk, 1);
		`CLOCK;
		`SET(clk, 0);
		`SET(j_exceed, 0);

		`ASSERT_EQ(mode_leds, LED_MODE_DONE, "Repeat done transitions to DONE mode");

		// DONE --> RESET --> INPUT
		`SET(rst, 1);
		`CLOCK;
		`SET(rst, 0);
		`CLOCK;

		`ASSERT_EQ(mode_leds, LED_MODE_INPUT, "After reset from DONE, should return to INPUT mode");

		$display("==== All tests completed ====");
		$finish;
	end

endmodule


