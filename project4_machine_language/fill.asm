// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: Fill/Fill.asm

// Runs an infinite loop that listens to the keyboard input. 
// When a key is pressed (any key), the program blackens the screen,
// (writes "black" in every pixel). When no key is pressed, 
// the program clears the screen (writes "white" in every pixel).

// 8K memory map starting at 16384 (8192)
// KB: RAM[24576] > ascii code or 0

@SCREEN
D=A // Set D to 16384
@R0
M=D // Set RAM[0] to 16384
@KBD
A=A-1
D=A // Set D to 24575
@R1
M=D // Set RAM[1] to 24575
@R0
D=D-M // Set D to 24575 - 16384
@R1
M=D // Set RAM[1] to 8191, counter


// Check if kbd is pressed, jump to blacken block
@KBD
D=M
@26
D;JNE

// Set pixels to 0000000000000000
@R0
A=M
M=0
@R0
M=M+1
@R1
M=M-1

// skip blacken block
@33
0;JMP

// Set pixels to 1111111111111111
@R0
A=M
M=-1
@R0
M=M+1
@R1
M=M-1

// set D to counter
@1
D=M

// if counter ran out start from beginning
@0
D;JLT

// if there are pixels remaining continue
@13
0;JMP