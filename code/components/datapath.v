
// datapath.v
module datapath (
    input         clk, reset,
    input [1:0]   ResultSrc,
    input         PCSrc, ALUSrc,
    input         RegWrite,
    input [1:0]   ImmSrc,
    input [3:0]   ALUControl,
	 input         jalr,
    output        Zero, ALUR31,
    output [31:0] PC,
    input  [31:0] Instr,
    output [31:0] Mem_WrAddr, Mem_WrData,
    input  [31:0] ReadData,
    output [31:0] Result
);

wire [31:0] PCNext, PCPlus4, PCTarget, auipcc, r, o;
wire [31:0] ImmExt, SrcA, SrcB, WriteData, ALUResult;

// next PC logic



mux2 #(32)     pcmux(PCPlus4, PCTarget, PCSrc, PCNext);
mux2 #(32)  preFFmux(PCNext, ALUResult, jalr, o); //jale
reset_ff #(32) pcreg(clk, reset, o, PC);
adder #(32)          pcadd4(PC, 32'd4, PCPlus4);
adder  #(32)        pcaddbranch(PC, ImmExt, PCTarget);





// register file logic
reg_file       rf (clk, RegWrite, Instr[19:15], Instr[24:20], Instr[11:7], Result, SrcA, WriteData);
imm_extend     ext (Instr[31:7], ImmSrc, ImmExt);

// ALU logic
mux2 #(32)     srcbmux(WriteData, ImmExt, ALUSrc, SrcB);
alu            alu (SrcA, SrcB, ALUControl, ALUResult, Zero);
adder #(32)      auipc({Instr[31:12], 12'b0}, PC, auipcc); //auipc, lui
mux2 #(32)     aumux(auipcc, {Instr[31:12], 12'b0},  Instr[5], r);
mux4 #(32)     resultmux(ALUResult, ReadData, PCPlus4, r, ResultSrc, Result); 

assign ALUR31=ALUResult[31];
assign Mem_WrData = WriteData;
assign Mem_WrAddr = ALUResult;

endmodule

