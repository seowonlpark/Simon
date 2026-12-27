module SimonControl(
    input clk,
    input rst,

    input is_legal,
    input correct,
    input j_equals_i,

    output reg j_clr,
    output reg j_inc,
    output reg i_clr,
    output reg i_inc,
    output reg level_en,
    output reg w_en,
    output reg dir,

    output reg [2:0] mode_leds
);

    reg [2:0] state, next_state;

    localparam INPUT    = 3'b001;
    localparam PLAYBACK = 3'b010;
    localparam REPEAT   = 3'b011;
    localparam DONE     = 3'b100;

    localparam LED_MODE_INPUT    = 3'b001;
    localparam LED_MODE_PLAYBACK = 3'b010;
    localparam LED_MODE_REPEAT   = 3'b100;
    localparam LED_MODE_DONE     = 3'b111;

    // Next state logic: only decides where to go next
    always @(*) begin
        next_state = state;
        case (state)
            INPUT: begin
                if (is_legal) next_state = PLAYBACK;
            end
            PLAYBACK: begin
                if (j_equals_i) next_state = REPEAT;
            end
            REPEAT: begin
                if (!correct)        next_state = DONE;
                else if (j_equals_i) next_state = INPUT;
            end
            DONE: begin
                next_state = DONE;
            end
        endcase
    end

    // Output logic: the only place control signals are set
    always @(*) begin
        j_clr     = 0;
        j_inc     = 0;
        i_clr     = 0;
        i_inc     = 0;
        level_en  = 0;
        w_en      = 0;
        dir       = 0;
        mode_leds = 3'b000;

        // The datapath checks j_clr before j_inc, so clearing wins
        case (state)
            INPUT: begin
                mode_leds = LED_MODE_INPUT;
                dir  = 1;
                w_en = 1;
            end
            PLAYBACK: begin
                mode_leds = LED_MODE_PLAYBACK;
                j_inc = 1;
                j_clr = j_equals_i;
            end
            REPEAT: begin
                mode_leds = LED_MODE_REPEAT;
                dir   = 1;
                j_inc = 1;
                j_clr = j_equals_i || !correct;
                i_inc = j_equals_i && correct;
            end
            DONE: begin
                mode_leds = LED_MODE_DONE;
                j_inc = 1;
                j_clr = j_equals_i;
            end
        endcase
    end

    // State register
    always @(posedge clk or posedge rst) begin
        if (rst)
            state <= INPUT;
        else
            state <= next_state;
    end

endmodule
