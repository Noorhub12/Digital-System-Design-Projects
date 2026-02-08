# Verilog-Based Tic Tac Toe Game
### CSE-304L Digital System Design Lab

This project implements a complete Tic Tac Toe game using Verilog HDL. The design follows a modular approach and simulates a human vs computer game on a 3×3 board.

---

## Project Overview
- Fully hardware-based game logic
- Finite State Machine (FSM) controlled gameplay
- Modular and reusable Verilog components
- Simulated and verified using a testbench

---

##  System Architecture

### Finite State Machine (FSM)
Controls game flow through the following states:
- **IDLE** – Wait for play signal or reset
- **PLAYER** – Accept human move
- **COMPUTER** – Execute computer move
- **GAME_DONE** – Win or draw detected

Outputs:
- `player_play`
- `computer_play`

---

## Major Modules
- `fsm_controller` – Game flow control
- `position_registers` – Stores 3×3 board state
- `illegal_move_detector` – Prevents invalid moves
- `position_decoder` – Converts move index to one-hot signal
- `winner_detector` – Checks all win conditions
- `nospace_detector` – Detects draw condition
- `tic_tac_toe_game` – Top-level integration module
- `tb_tic_tac_toe` – Simulation testbench

---

## Simulation
The testbench simulates a complete game:
- Player and computer turns
- Win detection
- Reset behavior
Waveforms were used to verify correctness and FSM transitions.

---

## Tools Used
- Verilog HDL
- Digital Logic Design principles
- Simulation via testbench (ModelSim / Vivado / Icarus)

---

## Files Included
- Project report (PDF)
- Verilog source files (or ZIP via Releases)
- Simulation outputs (if included)

**If source ZIP is large, it is available under GitHub Releases.**

---

## Author
- Noor ul Huda


Department of Computer Systems Engineering  
UET Peshawar
