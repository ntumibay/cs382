// Name: Noah Tumibay
// Partner's name if any: Christopher Bernard
// Pledge: I pledge my honor that I have abided by the Stevens Honor System.
.text
.global _start
.extern printf


/* char _uppercase(char lower) */
_uppercase:
    /* Your code here 
    
        You must follow calling convention,
        and make this a procedure.
    
    */
    SUB W0, W0, 32 /* subtract ascii by 32 to get uppercase letter */
    RET /* return to procedure */

/* int _toupper(char* string) */
_toupper:
    /* Your code here 

        You must call _uppercase() for every character in string.
        Both loop and recursion are good.

        You must follow calling convention,
        and make this a procedure.

    */
    SUB SP, SP, 8 /* make space on stack */
    STR X30, [SP] /* store x30 on stack so it does not get overwritten */

    MOV X8, 0 /* i=0 */
    MOV X9, X0 /* move address of string to x9 so we can store param for _uppercase */
loop:
    LDRB W0, [X9, X8] /* load current character into W10 */
    CMP W0, 0 /* check if null terminator has been reached */
    B.EQ exit /* branch to exit loop */
    BL _uppercase /* branch to make current char uppercase */
    STRB W0, [X9, X8] /* store the uppercase char back in str */
    ADD X8, X8, 1 /* increment i */
    B loop /* branch back to run loop again */

exit:
    MOV X0, X8 /* move num chars converted to X0 for proper cc */
    LDR X30, [SP] /* load return address back into X30 */
    ADD SP, SP, 8 /* restore stack pointer to its original location */
    RET /* done procedure */

_start:

    /* You code here:

        1. Call _toupper() to convert str;
        2. Call printf() to print outstr to show the result.
    
    */
    
    /* prinf - adr of string in X0, int to be printed in X1 */
    ADR X0, str // stores the address of str in X0
    BL _toupper /* call procedure */
    MOV X1, X0 /* move length to X1 */
    ADR X0, outstr /* set X0 as the address of string that must be  */
    ADR X2, str /* set address of  */
    BL printf // branch and link to printf

    //exit 
    MOV  X0, 0 
    MOV  X8, 93
    SVC  0


.data
str:    .string   "helloworld"
outstr: .string   "Converted %ld characters: %s\n"
/*
aarch64-linux-gnu-as lab6.s -o lab6.o
aarch64-linux-gnu-ld lab6.o -lc
qemu-aarch64 -L /usr/aarch64-linux-gnu a.out
*/
