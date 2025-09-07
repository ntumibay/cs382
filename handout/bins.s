/**
 * Name: Noah Tumibay
 * Pledge: I pledge my honor that I have abided by the Stevens Honor System.
*/


.text
.global _start

_start:
/* 1. Load array, length, and target
2. create low, high
3. binary search loop
    3a. check if low is less than or equal to high
        else, branch to not_found
    3b. calculate mid
    3c. if element at mid is equal to target, branch to found
    3d. else if element at mid is less than target, ignore left
    3e. else ignore right

 */
    ADR X1, arr // X1 equals the address pointing to the start of arr
    ADR X2, length // X2 equals the address of the length of the arr
    ADR X3, target // X3 equals the address of the target
    LDR X2, [X2] // load the length into X2 from its address in X2
    LDR X3, [X3] // load the target into X3 from its address in X3
    MOV X4, 0 // X4 = 0, this will be our low
    MOV X5, X2 // X5 = X2 = length, this will be our high
    SUB X5, X5, 1 // high = length - 1
    MOV X7, 8 // X7 = 8; for our byte-offset
bin_search: // label for binary search loop
    CMP X4, X5 // compare low and high
    B.GT not_found
    // calcluate mid, mid = low + (high - low) / 2
    SUB X6, X5, X4 // mid = high - low
    LSR X6, X6, 1 // mid = mid/2
    ADD X6, X6, X4 // mid = mid + low
    MUL X9, X7, X6 // X9 = X6 * X7, or X6 * 8
    LDR X8, [X1, X9] // load the element at mid into X8
    CMP X8, X3 // compare arr[mid] to target
    B.EQ found
    B.LT ignore_left
    // else ignore right
    SUB X5, X6, 1 // high = mid - 1
    B bin_search // branch back to top of loop
ignore_left: // recalculate low to ignore left
    ADD X4, X6, 1 // low = mid + 1
    B bin_search // branch back to top of loop

found: // label for when target is found
    ADR X1, msg1 // set X1 as the address of msg1
    MOV X4, 0 //X4 as counter = 0
count_msg1: // label for loop
    LDRB W3, [X1, X4] //Load the current char of msg1 into W3
    CBZ W3, break1 // if X3 is null terminator, branch to break1
    ADD X4, X4, 1 // increment our counter by 1
    B count_msg1 //branch back to top of loop
break1: //label for breaking out of count_msg1 loop
    MOV X0, 1 // set X0 to 1
    MOV X2, X4 // set X2 as X4 which is the length of msg1
    MOV X8, 64 // set X8 to 64 for print system call
    SVC 0 //system call

    B exit // branch to exit

not_found: // label when target is not found
    ADR X1, msg2 // set X1 as the address of msg2
    MOV X4, 0 //X4 as counter = 0
count_msg2: // label for loop
    LDRB W3, [X1, X4] //Load the current char of msg1 into W3
    CBZ W3, break2 // if X3 is null terminator, branch to break2
    ADD X4, X4, 1 // increment our counter by 1
    B count_msg2 //branch back to top of loop
break2: //label for breaking out of count_msg1 loop
    MOV X0, 1 // set X0 to 1
    MOV X2, X4 // set X2 as X4 which is the length of msg2
    MOV X8, 64 // set X8 to 64 for print system call
    SVC 0 //system call
    B exit // branch to exit

exit: // label for exiting
    MOV   X0, 0        // Pass 0 to exit()
    MOV   X8, 93       // Move syscall number 93 (exit) to X8
    SVC   0            // Invoke syscall


// aarch64-linux-gnu-as bins.s -o bins.o
// aarch64-linux-gnu-as bins_data.s -o bins_data.o
// aarch64-linux-gnu-ld bins.o bins_data.o -o bins
// qemu-aarch64 bins
/*
 * If you need additional data,
 * declare a .data segment and add the data here
 */