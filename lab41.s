/*
Name: Noah Tumibay
Lab Partner: Christopher Bernard
Pledge: I pledge my honor that I have abided by the Stevens Honor System.
*/
.text
.global _start

_start:
    MOV X1, 0 /* sets X1 as 0, represents the byte offset for current element in vectors */
    ADR X2, vec1 /* sets X2 as the address for vec1 */
    ADR X3, vec2 /* sets X3 as the address for vec1 */
branch1:
    LDR X4, [X2, X1] /* loads correct value from vec1 into X4 (thanks to byte offset X1) */
    LDR X5, [X3, X1] /* loads correct value from vec2 into X5 (thanks to byte offset X1) */
    MUL X6, X4, X5 /* multiplies current values in vec1 and vec2, stores in X6 */

    ADR X7, dot /* sets X7 as dots address */
    LDR X8, [X7] /* loads value from dot from X6 */
    ADD X9, X8, X6 /* adds current dot product to existing total */
    STR X9, [X7] /* sets dot as the new calculated value in memory */

    ADD X1, X1, 8 /* increases X1 by 8 to represent the change in index of vectors */

    CMP X1, 24 /* checks if X1 and 24 are equal */
    B.EQ end /* if comparison is equal then branch to end  */
    B branch1 /* otherwise branch back to bracnh1 */
    
end:
    MOV X0, 0 /* status <- 0 */
    MOV X8, 93 /* exit() is system call #93 */
    SVC 0 /* invoke system call */

.data
    vec1: .quad 10, 20, 30
    vec2: .quad 1, 2, 3
    dot:  .quad 0
