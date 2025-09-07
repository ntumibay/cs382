/**
 * Name: Noah Tumibay
 * Pledge: I pledge my honor that I have abided by the Stevens Honor System.
 */

.text
.global _start

_start:

/* Add your code here */
//get address of numstr
//find length of numstr with loop
//length will be k digits
//use loop2 to traverse numstr
//  at each element add onto sum the digit multiplied by 10 to the k
//  decrement k
// return sum

    ADR X1, numstr // X1 = &numstr;
    MOV X2, 0 // X2 = 0, this will be our counter, i
numstr_len: //label for length counting loop
    LDRB W3, [X1, X2] // load numstr[i] into W3
    CBZ W3, len_found // branch to len_found when W3 is the null terminator
    ADD X2, X2, 1 //increment counter X2 by 1
    B numstr_len // branch back to top of loop
len_found: // label for when length is found, X2 = len
    MOV X4, 0 //X4 = 0, our new counter
    MOV W0, 0 //W0 will be our sum
    MOV W10, 10 //W10 = 10;
traverse: //loop label for traversing
    CMP X2, 0 //compare
    B.EQ end //branch to end if X2 is equal to -1, (less than 0)
    LDRB W3, [X1, X4] // load numstr[X4] into W3
    SUB W3, W3, 48 // W3 = W3 - 48, subtract to go from ascii code to number
    MOV X5, X2 //save value of len into X5
    SUB X5, X5, 1 //subtract 1 from X5
ten: //loop for multiplying 10^X5
    CBZ X5, break // break out of ten loop if X5 is 0
    MUL W3, W3, W10 // W3 = W3 * W10, multiply W3 by 10
    SUB X5, X5, 1 //decrement X5
    B ten //branch back to top of ten loop
break: // break label for out of ten loop
    ADD W0, W0, W3 //add w3 to sum
    SUB X2, X2, 1 //decrement X2, length
    ADD X4, X4, 1 //increment counter
    B traverse // branch back to top of traverse loop
end: //label for (almost) end of sequence
    ADR X12, number //set address of number to X12
    LDR W13, [X12] //load number into w13
    ADD W0, W13, W0 //w0=w0+w13
    STR W0, [X12] //store sum into X12
    B exit //branch to exit
    
/* Do not change any part of the following code */
exit:
    MOV  X0, 1
    ADR  X1, number
    MOV  X2, 8
    MOV  X8, 64
    SVC  0
    MOV  X0, 0
    MOV  X8, 93
    SVC  0
    /* End of the code. */

// aarch64-linux-gnu-as atoi.s -o atoi.o
// aarch64-linux-gnu-as atoi_data.s -o atoi_data.o
// aarch64-linux-gnu-ld atoi.o atoi_data.o -o atoi
// qemu-aarch64 atoi
/*
 * If you need additional data,
 * declare a .data segment and add the data here
 */






