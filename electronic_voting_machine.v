`timescale 1ns/1ps

module electronic_voting_machine (
    input  wire       clk,
    input  wire       reset,

    input  wire       vote_A,
    input  wire       vote_B,
    input  wire       vote_C,
    input  wire       vote_D,

    output reg [7:0]  count_A,
    output reg [7:0]  count_B,
    output reg [7:0]  count_C,
    output reg [7:0]  count_D,

    output reg        vote_valid
);

    always @(posedge clk or posedge reset) begin

        if (reset) begin
            count_A    <= 8'd0;
            count_B    <= 8'd0;
            count_C    <= 8'd0;
            count_D    <= 8'd0;
            vote_valid <= 1'b0;
        end

        else begin

            // Default: no valid vote
            vote_valid <= 1'b0;

            // Candidate A
            if (vote_A && !vote_B && !vote_C && !vote_D) begin
                count_A    <= count_A + 1'b1;
                vote_valid <= 1'b1;
            end

            // Candidate B
            else if (vote_B && !vote_A && !vote_C && !vote_D) begin
                count_B    <= count_B + 1'b1;
                vote_valid <= 1'b1;
            end

            // Candidate C
            else if (vote_C && !vote_A && !vote_B && !vote_D) begin
                count_C    <= count_C + 1'b1;
                vote_valid <= 1'b1;
            end

            // Candidate D
            else if (vote_D && !vote_A && !vote_B && !vote_C) begin
                count_D    <= count_D + 1'b1;
                vote_valid <= 1'b1;
            end

            // No vote or multiple votes
            else begin
                vote_valid <= 1'b0;
            end

        end
    end

endmodule