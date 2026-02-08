`timescale 1ns / 1ps
// Testbench for TIC TAC TOE GAME

module tb_tic_tac_toe;

  // Inputs
  reg clock;
  reg reset;
  reg play;
  reg pc;
  reg [3:0] computer_position;
  reg [3:0] player_position;

  // Outputs
  wire [1:0] pos_led1;
  wire [1:0] pos_led2;
  wire [1:0] pos_led3;
  wire [1:0] pos_led4;
  wire [1:0] pos_led5;
  wire [1:0] pos_led6;
  wire [1:0] pos_led7;
  wire [1:0] pos_led8;
  wire [1:0] pos_led9;
  wire [1:0] who;

  // Instantiate the Unit Under Test (UUT)
  tic_tac_toe_game uut (
    .clock(clock), 
    .reset(reset), 
    .play(play), 
    .pc(pc), 
    .computer_position(computer_position), 
    .player_position(player_position), 
    .pos1(pos_led1), 
    .pos2(pos_led2), 
    .pos3(pos_led3), 
    .pos4(pos_led4), 
    .pos5(pos_led5), 
    .pos6(pos_led6), 
    .pos7(pos_led7), 
    .pos8(pos_led8), 
    .pos9(pos_led9), 
    .who(who)
  );

  // Generate clock signal (10ns period)
  initial begin
    clock = 0;
    forever #5 clock = ~clock;
  end

  // Test sequence
  initial begin
    // Initialize Inputs
    play = 0;
    pc = 0;
    reset = 1;
    player_position = 4'd0;
    computer_position = 4'd0;

    // Wait and release reset
    #20 reset = 0;
    #20;

    // ======== Turn 1: Player plays at position 0 ========
    play = 1;
    player_position = 4'd0;
    #20 play = 0;

    // ======== Turn 2: Computer plays at position 4 ========
    pc = 1;
    computer_position = 4'd4;
    #20 pc = 0;

    // ======== Turn 3: Player plays at position 1 ========
    #40;
    play = 1;
    player_position = 4'd1;
    #20 play = 0;

    // ======== Turn 4: Computer plays at position 8 ========
    pc = 1;
    computer_position = 4'd8;
    #20 pc = 0;

    // ======== Turn 5: Player plays at position 2 (win condition: 0,1,2) ========
    #40;
    play = 1;
    player_position = 4'd2;
    #20 play = 0;

    // Wait for game to end
    #100;

    // ======== Reset the game ========
    reset = 1;
    #20 reset = 0;

    // Finish simulation
    #100;
    $stop;
  end

endmodule

