
/*  
    Name: Noah Tumibay
    Pledge: I pledge my honor that I have abided by the Stevens Honor System.
 */
.global itoascii
/*
itoascii calling conventions:
- X0, first param
- leaf procedure, (callee)
- should 
 */
itoascii:
   prologue:
   SUB SP, SP, 8 //subtract to make stack frame for return address
   STR X30, [SP] // store return address to the stack pointer
// 1. get number of digits of parameter
   MOV X8, X0 //copy x0 to x8 ,
   MOV X9, 0 //set x9 as the counter,
   MOV X11, 10 //x11 = 10,
   num_digit_loop: // label for start of loop
      UDIV X8, X8, X11 //divide by 10 , 
      ADD X9, X9, 1 //else increment counter ,
      CBZ X8, num_digit_break // if equals zero, branch out ,
      B num_digit_loop //else branch to top of loop
   num_digit_break: // label to get out of loop
   //now x9 = length of int, num of digits 
// 2. for each digit, isolate it, get it's ascii code, add it to the result
   MOV X4, 0 // make x4 (our counter for result's byte offset) equal to zero,
   ADR X12, buffer // set x12 as the address of buffer, x12 = &buffer
   MOV X2, X9 // copy X9 into X2, this will be the length counter
   loop_iso_add: //loop for isolating digit then adding it to the result
   MOV X10, X2 //copy x2 to x10
   MOV X8, X0 // copy x0 to x8 again, copy = x8, initial = x0, 
   SUB X10, X10, 1 // length = length - 1, x10 = x10 - 1, 
   CBZ X10, add_to_result // if length == 0, branch to add_to_result
   div_loop: //label for loop to divide out starting digit
      UDIV X8, X8, X11 // X8 = X8 / 10,
      SUB X10, X10, 1 // decrement counter 
      CBZ X10, add_to_result // break out of loop if count == 0
      B div_loop //else loop back
      //now X8 = starting digit of initial
   add_to_result: //label to mark where we add copy to the result
   MOV X3, X8 // copy x8 into x3,
   ADD X3, X3, 48 //make isolated digit into its ascii value
   STRB W3, [X12, X4] // add ascii value to buffer
   ADD X4, X4, 1//increment x4 (counter) 
   SUB X2, X2, 1 //decrement length counter
   CBZ X2, itoascii_ret // return if length == 0, 
   //else remove isolated digit and repeat loop
   MOV X5, X2 // copy length into counter (x5),
   MOV X6, X8 // copy x8 into x6,
   rem_iso_loop: //label for loop to remove isolated digit
      MUL X6, X6, X11 //isolated digit gets multiplied by 10
      SUB X5, X5, 1 //decrement counter by 1, 
      CBZ X5, rem_iso_break //break out if counter == 0
   rem_iso_break: // label to break out of loop
   SUB X0, X0, X6 // remove isolated digit from initial, 
   B loop_iso_add //loop back to top of loop



itoascii_ret: //label for returning
   epilogue:
   MOV X0, X12 // move address of buffer into X0
   LDR X30, [SP]
   ADD SP, SP, 8
   RET
.data
    /* Put the converted string into buffer,
       and return the address of buffer */
    buffer: .fill 128, 1, 0


