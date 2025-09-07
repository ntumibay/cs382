// Name: Noah Tumibay
// Partner's name if any: Christopher Bernard
// Pledge: I pledge my honor that I have abided by the Stevens Honor System.
.text
.global _start

_start:
    //store variables in registers
    ADR X1, side_a //load address of side_a
    LDR X1, [X1] // store side_a in X1
    ADR X2, side_b //load address of side_b
    LDR X2, [X2] // store side_b in X2
    ADR X3, side_c //load address of side_c
    LDR X3, [X3] // store side_c in X3

    //make sure that side lengths are positive
    CMP X1, 0 //compares side_a and 0
    B.LT notTri // if negative, branch to print that it is not a triangle
    CMP X2, 0 //compares side_b and 0
    B.LT notTri // if negative, branch to print that it is not a triangle
    CMP X3, 0 //compares side_c and 0
    B.LT notTri // if negative, branch to print that it is not a triangle

    //compute squares
    MUL X4, X1, X1 // squares x1 or side_a, stores in X4
    MUL X5, X2, X2 // squares x2 or side_b, stores in X5
    MUL X6, X3, X3 // squares x3 or side_c, stores in X6

    ADD X7, X4, X5 // adds a^2 and b^2 for comparison

    //check if right triangle
    CMP X7, X6 // compares a^2 + b^2 and c^2
    B.EQ isTri // if a^2+b^2 is equal to c^2, branch to isTri
    B.NE notTri // if a^2+b^2 is not equal to c^2, branch to notTri

isTri:
    MOV X0, 1 /* destination (for printing, its value is 1) */
    ADR X1, yes /* set x1 as the address of the string to be printed */
    ADR X2, len_yes /* set x2 as the address of length of the string to be printed */
    LDR X2, [X2] /* load the data at the address in X2 to X2 */
    MOV X8, 64 /* set x8 as the system call number (for printing, its value is 64) */
    SVC 0 /* invoke system call */
    B end /* branch to terminate program */

notTri:
    MOV X0, 1 /* destination (for printing, its value is 1) */
    ADR X1, no /* set x1 as the address of the string to be printed */
    ADR X2, len_no /* set x3 as the address of length of the string to be printed */
    LDR X2, [X2] /* load the data at the address in X2 to X2 */
    MOV X8, 64 /* set x8 as the system call number (for printing, its value is 64) */
    SVC 0 /* invoke system call */
    B end /* branch to terminate program */

end:
    MOV X0, 0 /* status <- 0 */
    MOV X8, 93 /* exit() is system call #93 */
    SVC 0 /* invoke system call */

.data
    side_a: .quad 3
    side_b: .quad 4
    side_c: .quad 5
    yes: .string "It is a right triangle.\n"
    len_yes: .quad . - yes // Calculate the length of string yes
    no: .string "It is not a right triangle.\n"
    len_no: .quad . - no // Calculate the length of string no
