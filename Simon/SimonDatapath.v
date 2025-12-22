module SimonDatapath(
    input        clk,
    input        level,
    input  [3:0] pattern,
    input        rst,
    
    input        j_clr,
    input        j_inc,
    input        i_clr,
    input        i_inc,
    input        level_en,
    input        w_en,
    input        dir,
    
    output reg   is_legal,
    output reg   correct,
    output reg   j_equals_i,
    
    output reg [3:0] pattern_leds
);

    reg [5:0] i, j;
    reg curr_level;
    wire [3:0] r_data;

    always @(posedge clk) begin
        if (rst) begin
            i <= 0;
            j <= 0;
            curr_level <= level;
            
        end else begin
            if (level_en)
                curr_level <= level;
                
            if (i_clr) i <= 0;
            else if (i_inc) i <= i + 1;

            if (j_clr) j <= 0;
            else if (j_inc) j <= j + 1;
        end
    end

    Memory mem(
        .clk(clk),
        .rst(rst),
        .r_addr(j),
        .w_addr(i),
        .w_data(pattern),
        .w_en(w_en),
        .r_data(r_data)
    );

    always @(*) begin
        if (curr_level == 1 ||
            pattern == 4'b1000 ||
            pattern == 4'b0100 ||
            pattern == 4'b0010 ||
            pattern == 4'b0001)
            is_legal = 1;
        else
            is_legal = 0;

        j_equals_i = (j == i);
        correct = (pattern == r_data);

        if  (dir)
            pattern_leds = pattern;
        else
            pattern_leds = r_data;
    end

endmodule
