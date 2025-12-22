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

    always @(*) begin
        next_state = state;
        case (state)
            INPUT: begin
                if (is_legal) next_state = PLAYBACK;
                else next_state = INPUT;
            end
            PLAYBACK: begin
                if (j_equals_i) begin
                    next_state = REPEAT;
                    j_clr = 1;
                end    
                else begin 
                    next_state = PLAYBACK;
                    j_clr = 0;
                end    
            end
            REPEAT: begin
                if (j_equals_i && correct) begin
                    next_state = INPUT;
                    j_clr = 1;
                    i_inc = 1;
                end    
                else if (!j_equals_i && correct) begin
                    next_state = REPEAT;
                end
                else if (!correct) begin
                    next_state = DONE;
                    j_clr = 1;
                end
            end
            DONE: begin
                if (j_equals_i) begin
                    next_state = DONE;
                    j_clr = 1;
                end
                else if (!j_equals_i) begin
                    next_state = DONE;
                    j_inc = 1;
                    j_clr = 0;
                end                
            end
        endcase
    end

    always @(*) begin
        j_clr    = 0;
        j_inc    = 0;
        i_clr    = 0;
        i_inc    = 0;
        level_en = 0;
        w_en     = 0;
        dir      = 0;
        mode_leds = 3'b000;

        case (state)
            INPUT: begin
                mode_leds = LED_MODE_INPUT;
                dir = 1;
                w_en = 1;
                j_inc = 0;
            end
            PLAYBACK: begin
                mode_leds = LED_MODE_PLAYBACK;
                dir = 0;
                w_en = 0;
                j_inc = 1;
            end
            REPEAT: begin
                mode_leds = LED_MODE_REPEAT;
                dir = 1;
                w_en = 0;
                j_inc = 1;
            end
            DONE: begin
                mode_leds = LED_MODE_DONE;
                dir = 0;
                j_inc = 1;
            end
        endcase
    end

    always @(posedge clk or posedge rst) begin
        if (rst)
            state <= INPUT;
        else
            state <= next_state;
    end

endmodule
