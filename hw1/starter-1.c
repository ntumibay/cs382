#include <stdio.h>

/*
   Your name and honor code: Noah Tumibay
   I pledge my honor that I have abided by Stevens Honor System.
   State the sorting algorithm you chose in task 3: Bubble Sort
   State if you want to be considered for bonus points in task 3: Yes
*/

void copy_str(char* src, char* dst) {
    int i = 0;
    loop:
        if(*src == '\0'){
            dst[i] = '\0';
            return;
        }
        dst[i] = *src;
        i++;
        src++;
        goto loop;
}

int dot_prod(char* vec_a, char* vec_b, int length, int size_elem) {
    /* Your code here
       Do not cast the vectors directly, such as
       int* va = (int*)vec_a;
    */
    int i = 0;
    int sum = 0;
    int int_a;
    int int_b;
    start:
        if(i == length){
            return sum;
        }
        int_a = *(int*)(vec_a + (i * size_elem));
        int_b = *(int*)(vec_b + (i * size_elem));
        sum += int_a * int_b;
        i++;
    goto start;

    return sum; // Please modify this line as needed
   
}

void sort_nib(int* arr, int length) {
    char nibs[length*8];
    int i = 0;
    int j = 0;
    char temp;
    char temp2;

    // int arr to char arr
    start:
        if(i > ((length*8 / 2)-1)){
            i=0;
            goto bubble;
        }
        temp = *(((char*)arr) + i);
        nibs[2*i] = temp >> 4 & 15;
        nibs[2*i + 1] = temp & 15;
        i++;
    goto start;
    
    // bubble sort
    bubble:
        if(i >= length*8 - 1){
            i = 0;
            goto loop1; //exit bubble
        }
        inner:
            if(j >= length*8 - i - 1){
                i++;
                j=0;
                goto bubble;
            }
            if (nibs[j] > nibs[j + 1]) {
                temp2 = nibs[j];
                nibs[j] = nibs[j+1];
                nibs[j+1] = temp2;
            }
            j++;
            goto inner;

    // char arr to int arr
    loop1:
        j=0;
        if(i >= length){
            return;
        }
        arr[i] = 0;
        loop2:
            if(j > 7){
                i++;
                goto loop1;
            }
            arr[i] |= nibs[(8*i) + j] << 4*(7-j);
            j++;
            goto loop2;
        goto loop1;
}


int main(int argc, char** argv) {

    /**
     * Task 1
     */

    char str1[] = "382 is the best!";
    char str2[100] = {0};

    copy_str(str1,str2);
    puts(str1);
    puts(str2);

    /**
     * Task 2
     *
    */
    int vec_a[3] = {12, 34, 10};
    int vec_b[3] = {10, 20, 30};
    int dot = dot_prod((char*)vec_a, (char*)vec_b, 3, sizeof(int));
    
    printf("%d\n",dot);

    /**
     * Task 3
     *
    */
    int arr[3] = {0x12BFDA09, 0x9089CDBA, 0x56788910};
    sort_nib(arr, 3);
    for(int i = 0; i<3; i++) {
        printf("0x%x ", arr[i]);
    }
    puts(" ");
    
    return 0;
}
