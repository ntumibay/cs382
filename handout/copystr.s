/**
 * Name: Noah Tumibay
 * Pledge: I pledge my honor that I have abided by the Stevens Honor System.
*/

.text
.global _start

_start: //starting label
    MOV X1, 0 // counter = 0
    ADR X2, src_str // X2 = &src_str;
    ADR X3, dst_str // X3 = &dst_str;
    LDRB W4, [X2, X1] // load the current element of src_str into W4 using counter
    CBZ W4, empty //if w4 is the null term, then branch to empty
loop1: //first loop label
    LDRB W4, [X2, X1] // load the current element of src_str into W4 using counter
    CBZ W4, count_len // if W4 is equal to 0 (null terminator), branch to count_len
    STRB W4, [X3, X1] // else, store W4 into W4 (&dst_str) by an increment of counter.
    ADD X1, X1, 1 // increment counter by 1 for 1 byte (char)
    B loop1 // branch back to loop1

count_len: // label for where we count the length of the string
    MOV X1, 0 // set counter back to 0
loop2: //loop for counting length
    LDRB W5, [X3, X1] // load a byte of dst_str from X3 by the counter to W5
    CBZ W5, print // if W5 is the null terminator, branch to print
    ADD X1, X1, 1 // else, increment counter by 1
    B loop2
print: //label for when we are printing
    MOV X0, 1 // for stdout
    MOV X2, X1 // move in the length into X2
    ADR X1, dst_str // address of string to print out
    MOV X8, 64 // set X8 to 64 for print system call
    SVC 0 // system call
    B exit //branch to exit
empty:
    MOV X0, 1 // for stdout
    STR W4, [X3] //store @4 into address X3
    MOV X2, 1 //make X2 1 for length of empty string
    ADR X1, dst_str // address of string to print out
    MOV X8, 64 // set X8 to 64 for print system call
    SVC 0 // system call
exit:
    //exit calls
    MOV   X0, 0        // Pass 0 to exit()
    MOV   X8, 93       // Move syscall number 93 (exit) to X8
    SVC   0            // Invoke syscall
/*
 * If you need additional data,
 * declare a .data segment and add the data here
 */