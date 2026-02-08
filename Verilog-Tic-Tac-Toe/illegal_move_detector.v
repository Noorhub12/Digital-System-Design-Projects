module illegal_move_detector(
    input [1:0] pos1,pos2,pos3,pos4,pos5,pos6,pos7,pos8,pos9,
    input [8:0] PC_en, PL_en,
    output wire illegal_move
);

wire [8:0] player_illegal;
wire [8:0] computer_illegal;

assign player_illegal[0] = (pos1[1] | pos1[0]) & PL_en[0];
assign player_illegal[1] = (pos2[1] | pos2[0]) & PL_en[1];
assign player_illegal[2] = (pos3[1] | pos3[0]) & PL_en[2];
assign player_illegal[3] = (pos4[1] | pos4[0]) & PL_en[3];
assign player_illegal[4] = (pos5[1] | pos5[0]) & PL_en[4];
assign player_illegal[5] = (pos6[1] | pos6[0]) & PL_en[5];
assign player_illegal[6] = (pos7[1] | pos7[0]) & PL_en[6];
assign player_illegal[7] = (pos8[1] | pos8[0]) & PL_en[7];
assign player_illegal[8] = (pos9[1] | pos9[0]) & PL_en[8];

assign computer_illegal[0] = (pos1[1] | pos1[0]) & PC_en[0];
assign computer_illegal[1] = (pos2[1] | pos2[0]) & PC_en[1];
assign computer_illegal[2] = (pos3[1] | pos3[0]) & PC_en[2];
assign computer_illegal[3] = (pos4[1] | pos4[0]) & PC_en[3];
assign computer_illegal[4] = (pos5[1] | pos5[0]) & PC_en[4];
assign computer_illegal[5] = (pos6[1] | pos6[0]) & PC_en[5];
assign computer_illegal[6] = (pos7[1] | pos7[0]) & PC_en[6];
assign computer_illegal[7] = (pos8[1] | pos8[0]) & PC_en[7];
assign computer_illegal[8] = (pos9[1] | pos9[0]) & PC_en[8];

assign illegal_move = |player_illegal | |computer_illegal;

endmodule

