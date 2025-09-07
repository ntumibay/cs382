.text
.global _start

_start:
    /* get every element, multiply, add the result to dot, go back to loop*/
    MOV X1, 0 // sets the X1 register to 0, this will be our counter to iterate through vec1 and vec2
    ADR X2, vec1 // sets the X2 register to the memory address of vec1
    ADR X3, vec2 // sets X3 as the memory address of vec2
    ADR X7, dot // sets X10 as the memory address of dot

loop:
    LDR X4, [X2, X1] // loads the value addressed by X2 to X4 register, X1 is the byte offset to load the correct element
    LDR X5, [X3, X1] // loads the value addressed by X3 to X5 register, X1 is the byte offset
    MUL X6, X4, X5 // multiplies the loaded values and stores it into the X6 register

    LDR X8, [X7]
    ADD X8, X8, X6
    STR X8, [X7]

    ADD X1, X1, 8

    CMP X1, 24
    B.EQ loop
    B end

end:
    MOV X0 0 /* status <- 0 */ 
    MOV X8 93 S



.data
    vec1: .quad 10, 20, 30
    vec2: .quad 1, 2, 3
    dot: .quad 0