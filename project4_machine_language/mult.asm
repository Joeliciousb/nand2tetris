// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: Mult/Mult.asm

// Multiplies R0 and R1 and stores the result in R2.
// (R0, R1, R2 refer to RAM[0], RAM[1], and RAM[2], respectively.)

// 0 * 3

@2 
M=0 // reset RAM[2] to 0 once

@0 
D=M
@23
D;JLE // stop executing if RAM[0] <= 0

@1
D=M
@23
D;JLE // stop executing if RAM[1] <= 0

@0
D=M // D = RAM[0]

@3
M=D // RAM[3] = RAM[0], counter

// Start loop
@1
D=M // D = RAM[1]
@2
M=D+M // RAM[2] = RAM[1] + RAM[2]

@3 
M=M-1 // RAM[3] = RAM[3] - 1

D=M // D = RAM[3]
@14
D;JGT // If RAM[3] > 0 
// End loop

(END)
@END
0;JMP