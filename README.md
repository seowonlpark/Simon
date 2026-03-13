# Simon (Verilog Hardware Implementation)

A **hardware implementation of the classic Simon memory game** written in **Verilog**, designed using a modular **datapath and control architecture**.  

The project demonstrates how interactive digital systems can be implemented at the hardware level using **finite state machines, sequential logic, and modular Verilog design**.

The system generates a sequence of signals that the player must repeat correctly to progress through the game.

---

## Description

This project recreates the classic **Simon memory game** as a hardware system. The game presents a sequence of signals to the player, which must be repeated correctly in order to advance.

The design separates the system into independent components using a **datapath + control architecture**, a common design pattern used in digital hardware and processor design.

Core digital design concepts explored include:

- finite state machines (FSMs)
- datapath and control separation
- sequential logic
- hardware modularity
- simulation and testbench-driven verification

---

## Features

- Verilog implementation of a hardware-based Simon game
- Modular **datapath + control architecture**
- Finite state machine for game flow control
- Memory module for storing Simon sequences
- Player input verification logic
- Testbenches for module-level and system-level simulation

---

## Project Structure

```
Simon/

Simon.v              # Top-level Simon game module
SimonControl.v       # Control FSM managing game states
SimonDatapath.v      # Datapath handling sequence storage and comparison

Memory.v             # Sequence memory module

Simon.t.v            # Top-level simulation testbench
SimonControl.t.v     # Control module testbench
SimonDatapath.t.v    # Datapath module testbench
SimonTA.t.v          # Additional testing and verification
```

---

## Architecture

The design follows a **controller/datapath architecture**.

### Control Unit

The control module implements a **finite state machine** responsible for managing game behavior, including:

- generating the Simon sequence
- presenting signals to the player
- reading player input
- determining whether the player sequence is correct
- advancing the game state or ending the game

File: `SimonControl.v`

### Datapath

The datapath performs the core data operations required for gameplay:

- storing the Simon sequence
- comparing player inputs to expected values
- tracking the player's progress through the sequence

File: `SimonDatapath.v`

---

## Key Concepts Demonstrated

This project demonstrates several core digital hardware design concepts:

- finite state machine design
- datapath/control separation
- register-transfer level (RTL) design in Verilog
- modular hardware system design
- sequence storage and comparison logic
- hardware simulation and verification using testbenches

---

## Author

**Lucy Park**  
Princeton University  
Electrical and Computer Engineering
