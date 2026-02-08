module nospace_detector(
    input [1:0] pos1,pos2,pos3,pos4,pos5,pos6,pos7,pos8,pos9,
    output wire no_space
);

assign no_space = (|pos1) & (|pos2) & (|pos3) & 
                  (|pos4) & (|pos5) & (|pos6) & 
                  (|pos7) & (|pos8) & (|pos9);

endmodule

