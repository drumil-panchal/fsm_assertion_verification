# FSM Assertion-Based Verification (SVA)

## Overview

This project demonstrates Assertion-Based Verification (ABV) of a one-hot encoded Finite State Machine (FSM) using SystemVerilog Assertions (SVA).

The design consists of a 3-state FSM (`idle`, `s0`, `s1`) with synchronous reset and input-driven state transitions. Assertions are used to verify encoding correctness, transition behavior, reset dominance, output logic, and state-space coverage.

The goal of this project is to practice writing temporal properties using SVA and applying assertion-driven methodology to RTL verification.

---

## Design Description

The FSM has:

- One-hot encoded states:
  - `idle = 3'b001`
  - `s0   = 3'b010`
  - `s1   = 3'b100`
- Synchronous reset
- Input `din`
- Output `dout`
- Registered state update
- Combinational next-state logic

---

## Verification Strategy

Assertions were written to verify:

### 1. One-Hot State Encoding
Ensures that the FSM state remains strictly one-hot encoded at every clock edge.

### 2. Reset checl
Ensures the FSM enters `idle` state when reset is asserted.

### 3. State Transition Correctness 
Verifies correct state transitions based on input `din` using sequence-based temporal properties and disable iff(rst) gating.

Transitions validated:

- idle -> s0

- s0 -> s1 (if din = 1)

- s0 -> s0 (if din = 0)

- s1 -> s0 (if din = 1)

- s1 -> s1 (if din = 0)


### 4. Property ensure all states are exercised during simulation.

### 5. Output Behavior
Verifies correct output generation based on state transitions using `$past` sampling.


