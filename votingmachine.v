module votingmachine(
    input clk,
    input rst,
    input vote1,
    input vote2,
    input vote3,
    input end_vote,
    output reg [3:0] count1 = 0,
    output reg [3:0] count2 = 0,
    output reg [3:0] count3 = 0,
    output reg [1:0] winner
);

    // Counting votes
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count1 <= 0;
            count2 <= 0;
            count3 <= 0;
        end else begin
            if (vote1) count1 <= count1 + 1;
            if (vote2) count2 <= count2 + 1;
            if (vote3) count3 <= count3 + 1;
        end
    end

    // Determine the winner with tie condition
    always @(posedge end_vote) begin
        if ((count1 == count2) && (count1 == count3) && (count2 == count3))
            winner <= 2'b00; // Tie condition
        else if (count1 == count2 && count3 > count1)
            winner <= 2'b11; // Candidate 1 is the winner
        else if (count2 == count3 && count1 > count3)
            winner <= 2'b01; // Candidate 2 is the winner
        else if (count3 == count1 && count2 > count1)
            winner <= 2'b10; // Candidate 3 is the winner
        else if (count1 > count2 && count1 > count3)
            winner <= 2'b01;
        else if (count2 > count1 && count2 > count3)
            winner <= 2'b10;
        else if (count3 > count2 && count3 > count1)
            winner <= 2'b11;
    end

endmodule
