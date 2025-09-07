/*
Name: Noah Tumibay
Lab Partner: Christopher Bernard
Pledge: I pledge my honor that I have abided by the Stevens Honor System.
*/
.text
.global _start

_start:
    MOV X0, 1 /* destination (for printing, its value is 1) */
    ADR X1, msg /* set x1 as the address of the string to be printed */
    ADR X3, length /* set x3 as the address of length of the string to be printed */
    LDR X2, [X3] /* load the data from address in X3 to X2 */
    MOV X8, 64 /* set x8 as the system call number (for printing, its value is 64) */
    SVC 0 // invoke system call 
    
    MOV X0, 0 /* status <- 0 */
    MOV X8, 93 /* exit() is system call #93 */
    SVC 0 /* invoke system call */

.data
    msg: .string "Hello World!\n"
    length: .quad 14
