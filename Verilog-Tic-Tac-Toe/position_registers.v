module position_registers(
    input clock,
    input reset,
    input illegal_move,
    input [8:0] PC_en,
    input [8:0] PL_en,
    output reg [1:0] pos1, pos2, pos3, pos4, pos5, pos6, pos7, pos8, pos9
);

// Position 1
always @(posedge clock or posedge reset) begin
    if (reset) pos1 <= 2'b00;
    else if (illegal_move) pos1 <= pos1;
    else if (PC_en[0]) pos1 <= 2'b10;
    else if (PL_en[0]) pos1 <= 2'b01;
end

// Position 2
always @(posedge clock or posedge reset) begin
    if (reset) pos2 <= 2'b00;
    else if (illegal_move) pos2 <= pos2;
    else if (PC_en[1]) pos2 <= 2'b10;
    else if (PL_en[1]) pos2 <= 2'b01;
end

// Position 3
always @(posedge clock or posedge reset) begin
    if (reset) pos3 <= 2'b00;
    else if (illegal_move) pos3 <= pos3;
    else if (PC_en[2]) pos3 <= 2'b10;
    else if (PL_en[2]) pos3 <= 2'b01;
end

// Position 4
always @(posedge clock or posedge reset) begin
    if (reset) pos4 <= 2'b00;
    else if (illegal_move) pos4 <= pos4;
    else if (PC_en[3]) pos4 <= 2'b10;
    else if (PL_en[3]) pos4 <= 2'b01;
end

// Position 5
always @(posedge clock or posedge reset) begin
    if (reset) pos5 <= 2'b00;
    else if (illegal_move) pos5 <= pos5;
    else if (PC_en[4]) pos5 <= 2'b10;
    else if (PL_en[4]) pos5 <= 2'b01;
end

// Position 6
always @(posedge clock or posedge reset) begin
    if (reset) pos6 <= 2'b00;
    else if (illegal_move) pos6 <= pos6;
    else if (PC_en[5]) pos6 <= 2'b10;
    else if (PL_en[5]) pos6 <= 2'b01;
end

// Position 7
always @(posedge clock or posedge reset) begin
    if (reset) pos7 <= 2'b00;
    else if (illegal_move) pos7 <= pos7;
    else if (PC_en[6]) pos7 <= 2'b10;
    else if (PL_en[6]) pos7 <= 2'b01;
end

// Position 8
always @(posedge clock or posedge reset) begin
    if (reset) pos8 <= 2'b00;
    else if (illegal_move) pos8 <= pos8;
    else if (PC_en[7]) pos8 <= 2'b10;
    else if (PL_en[7]) pos8 <= 2'b01;
end

// Position 9
always @(posedge clock or posedge reset) begin
    if (reset) pos9 <= 2'b00;
    else if (illegal_move) pos9 <= pos9;
    else if (PC_en[8]) pos9 <= 2'b10;
    else if (PL_en[8]) pos9 <= 2'b01;
end

endmodule

