// Name: Noah Tumibay
// Partner's name if any: Christopher Bernard
// Pledge: I pledge my honor that I have abided by the Stevens Honor System.

.text
.global _start
.extern scanf

_start:
    
    ADR   X0, fmt_str   // Load address of formated string
    ADR   X1, left      // Load &left
    ADR   X2, right     // Load &right
    ADR   X3, target    // Load &target
    BL    scanf         // scanf("%ld %ld %ld", &left, &right, &target);

    ADR   X1, left      // Load &left
    LDR   X1, [X1]      // Store left in X1
    ADR   X2, right     // Load &right
    LDR   X2, [X2]      // Store right in X2
    ADR   X3, target    // Load &target
    LDR   X3, [X3]      // Store target in X3

    CMP X3, X1  // Comparing target with left
    B.GT check_right // if target is greater than left, branch to check_right
    B not_in_range   // else branch to not_in_range

not_in_range:
    MOV X0, 1 /* destination (for printing, its value is 1) */
    ADR X1, no /* set x1 as the address of the string to be printed */
    ADR X2, len_no /* set x2 as the address of length of the no string to be printed */
    LDR X2, [X2] /* load the data from address in X2 to X2 */
    MOV X8, 64 /* set x8 as the system call number (for printing, its value is 64) */
    SVC 0 // invoke system call 
    B exit //branch to exit, to terminate program

check_right:
    CMP X3, X2 // comparing target with right
    B.LT in_range   // if target is less than right, branch to in_range
    B not_in_range  // else branch to not_in_range

in_range:
    MOV X0, 1 /* destination (for printing, its value is 1) */
    ADR X1, yes /* set x1 as the address of the string to be printed */
    ADR X2, len_yes /* set x2 as the address of length of the yes string to be printed */
    LDR X2, [X2] /* load the data from address in X2 to X2 */
    MOV X8, 64 /* set x8 as the system call number (for printing, its value is 64) */
    SVC 0 // invoke system call 
    B exit //branch to exit, to terminate program

exit:
    MOV   X0, 0        // Pass 0 to exit()
    MOV   X8, 93       // Move syscall number 93 (exit) to X8
    SVC   0            // Invoke syscall

.data
    left:    .quad     0
    right:   .quad     0
    target:  .quad     0
    fmt_str: .string   "%ld%ld%ld"
    yes:     .string   "Target is in range\n"
    len_yes: .quad     . - yes  // Calculate the length of string yes
    no:      .string   "Target is not in range\n"
    len_no:  .quad     . - no   // Calculate the length of string no
