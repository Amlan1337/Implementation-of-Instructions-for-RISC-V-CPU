# Implementation-of-Instructions-for-RISC-V-CPU
16 instructions were implemneted in the single sycle RISC-V CPU boiler plate provided by e yantra 2026-2027 Logic Quest Theme in Verilog and the design was simulated and verified using test benches provided by e yantra 2026-2027 Logic Quest Theme. 

# Concept
A Single Cycle RISC-V CPU is a simple processor design that finishes one full RISC-V instruction in one clock tick.
In a Single Cycle RISC-V CPU, every instruction starts and ends inside one clock beat. It reads the instruction, figures out what to do, does the math, uses memory if needed, and saves the answer before the next tick. Because every tick must wait for the slowest step (often memory access), the clock has to run fairly slow. Still, it is easy to build and great for learning hardware design.

# Files
Different files are designed with the names of the components or systems they are implementing.

# Instructions Implemented
 addi implementation for x0 
 addi implementation 
 slli implementation 
 slti implementation  
 sltiu implementation 
 xori implementation 
 srai implementation 
 ori implementation 
 andi implementation 
 add implementation 
 sub implementation 
 sll implementation 
 slt implementation 
 xor implementation 
 srl implementation 
 sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 
sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 
 sra implementation 

 # Simulation
 Quartus Prime Lite 20.1 with ModelSim: open clock_pwm.qpf, compile, then choose Tools > Run Simulation Tool > RTL Simulation.

Icarus Verilog: bash run_sim.sh

# Limitations

Not pipelined, less efficient in terms of time taken for each instruction.

# Credits

Team eYRC#2633 (Logic Quest theme, eYRC 2026-27): Tamanna Kumari, Priyanshu Singh, Pranjal Singh, Amlan Mishra.

Boilerplate and testbenches are from the e-Yantra theme repository; file and module names were changed here.
