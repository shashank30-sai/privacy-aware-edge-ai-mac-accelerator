# Privacy-Aware Edge AI Accelerator using Pipelined MAC Architecture

## Overview
This project implements an FPGA-based Edge AI accelerator using Verilog RTL. It performs AI inference locally using a pipelined MAC architecture and integrates an encryption module to ensure data privacy.

## Key Features
- Edge AI processing (no cloud dependency)
- Single-layer perceptron implementation
- Parallel MAC (Multiply-Accumulate) architecture
- Pipelined datapath for high throughput
- XOR-based encryption for secure output

## Architecture
1. Input Registers – Synchronize input data
2. MAC Array – Perform parallel multiply-accumulate operations
3. Aggregator – Compute final output
4. Encryption Module – Secure output using XOR key

## Tools Used
- Verilog RTL
- Vivado (Synthesis)

## Results
- Verified functional correctness using testbench
- Demonstrated pipelined execution
- Output successfully encrypted

## Folder Structure
- rtl/ → RTL modules
- tb/ → Testbench
- docs/ → Architecture diagrams
- results/ → Simulation waveforms

## Future Work
- Multi-layer neural network support
- AES-based encryption
- FPGA hardware deployment
