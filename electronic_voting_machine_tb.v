`timescale 1ns/1ps

module electronic_voting_machine_tb;

    reg clk;
    reg reset;

    reg vote_A;
    reg vote_B;
    reg vote_C;
    reg vote_D;

    wire [7:0] count_A;
    wire [7:0] count_B;
    wire [7:0] count_C;
    wire [7:0] count_D;

    wire vote_valid;

    // Instantiate EVM
    electronic_voting_machine uut (
        .clk(clk),
        .reset(reset),

        .vote_A(vote_A),
        .vote_B(vote_B),
        .vote_C(vote_C),
        .vote_D(vote_D),

        .count_A(count_A),
        .count_B(count_B),
        .count_C(count_C),
        .count_D(count_D),

        .vote_valid(vote_valid)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Task for voting
    task cast_vote;
        input [1:0] candidate;
        begin

            case (candidate)

                2'd0: vote_A = 1'b1;
                2'd1: vote_B = 1'b1;
                2'd2: vote_C = 1'b1;
                2'd3: vote_D = 1'b1;

            endcase

            #10;

            vote_A = 1'b0;
            vote_B = 1'b0;
            vote_C = 1'b0;
            vote_D = 1'b0;

            #10;

        end
    endtask

    initial begin

        // Generate waveform
        $dumpfile("electronic_voting_machine.vcd");
        $dumpvars(0, electronic_voting_machine_tb);

        // Initial values
        clk    = 1'b0;
        reset  = 1'b1;

        vote_A = 1'b0;
        vote_B = 1'b0;
        vote_C = 1'b0;
        vote_D = 1'b0;

        // Reset
        #20;
        reset = 1'b0;

        $display("========================================");
        $display("ELECTRONIC VOTING MACHINE SIMULATION");
        $display("========================================");

        // Candidate A - 2 votes
        cast_vote(2'd0);
        cast_vote(2'd0);

        // Candidate B - 3 votes
        cast_vote(2'd1);
        cast_vote(2'd1);
        cast_vote(2'd1);

        // Candidate C - 1 vote
        cast_vote(2'd2);

        // Candidate D - 2 votes
        cast_vote(2'd3);
        cast_vote(2'd3);

        // Invalid vote
        vote_A = 1'b1;
        vote_B = 1'b1;

        #10;

        vote_A = 1'b0;
        vote_B = 1'b0;

        #10;

        // Display final results
        $display("----------------------------------------");
        $display("FINAL VOTING RESULTS");
        $display("----------------------------------------");

        $display("Candidate A Votes = %d", count_A);
        $display("Candidate B Votes = %d", count_B);
        $display("Candidate C Votes = %d", count_C);
        $display("Candidate D Votes = %d", count_D);

        $display("----------------------------------------");

        if ((count_A == 2) &&
            (count_B == 3) &&
            (count_C == 1) &&
            (count_D == 2)) begin

            $display("SIMULATION RESULT: PASS");

        end
        else begin

            $display("SIMULATION RESULT: FAIL");

        end

        $display("========================================");

        #10;
        $finish;

    end

endmodule