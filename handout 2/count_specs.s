
/*  Name: Noah Tumibay 
    Pledge: I pledge my honor that I have abided by the Stevens Honor System
 */

.global count_specs

count_specs:
    //X0 holds address of str
    // creating stack frame
    SUB SP, SP, 8 //subtract for return address
    STR X30, [SP] //store x30 into stack
    MOV X4, 0 //off-set initialized
    MOV X5, 0 //counter initialized
    specs_loop:
    LDRB W3, [X0, X4] // Load an element of the string into w2
    ADD X6, X4, 1 //set x6 as the following 
    CBZ W3, end_specs // if null terminator reached, end
    CMP W3, 37 // Check if W2 is equal to '%'
    B.EQ next //if equal, branch to next
    ADD X4, X4, 1 //increment off-set
    B specs_loop //else loop back
    next: //check next element
    LDRB W3, [X0, X6]
    CBZ W3, end_specs //reached null terminator
    CMP W3, 97
    B.EQ add_count //if equal to 'a' increment counter
    B skip //else skip over it
    add_count:
    ADD X5, X5, 1 //increment counter
    skip:
    ADD X4, X4, 1 //increment off-set
    B specs_loop // loop back


    end_specs: //end of specs
        MOV X0, X5
        LDR X30, [SP]
        ADD SP, SP, 8
        RET




/*
    Declare .data here if you need.
*/
