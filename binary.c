/*******************************************************************************
 * Filename: starter.c
 * Author  : Noah Tumibay, Christopher Bernard
 * Version : 1.0
 * Date    : September 10, 2024
 * Description: Program that can print out the binary pattern of any 32-bit integer numbers.
 * Pledge  : I pledge my honor that I have abided by the Stevens Honor System.
 ******************************************************************************/
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

void display(int8_t bit) {
    putchar(bit + 48);
}

void display_32(int32_t num) {
    for(int i = 31; i >= 0; i--){
        if((num >> i) & 1){
            display(1);
        } else{
            display(0);
        }
    }
    printf("\n");
}

int main(int argc, char const *argv[]) {
    display_32(8);
    display_32(1);
    display_32(65535);
    return 0;
}