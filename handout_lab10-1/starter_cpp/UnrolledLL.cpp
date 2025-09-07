#include "UnrolledLL.h"
/*
Name: Noah Tumibay
Collaborator: Christopher Bernard
version 2
Pledge: I pledge my honor that I have abided by the Stevens Honor System.
*/
/**
 * Constructor for a node in the unrolled linked list.
 * This should create a node with the given block siz.
 * @param size Size of the list
 * @param blksize Size of each block
 */
uNode::uNode(uNode* prev, u_int64_t blksize) : blksize(blksize) {
    /* Your code here */
	datagrp = new int[blksize];
	next = nullptr;
}

/**
 * Destructor for a node in the unrolled linked list.
 * This should deallocate all memory associated with the uNode.
 */
uNode::~uNode() {
	delete[] datagrp;
};

/**
 * Constructor for the unrolled linked list.
 * This should create a linked list of uNodes.
 * @param size Size of the list
 * @param blksize Size of each block
 */
UnrolledLL::UnrolledLL(u_int64_t size, u_int64_t blksize) {
    /* Your code here */
	int count = 0;
	uNode *prev = nullptr;
	len = size/blksize;
	while(count != len){
		uNode *n = new uNode(prev, blksize);
		if (prev != nullptr) {
    		prev->next = n;
		}
		if(count == 0) head = n;
		prev = n;
		count++;
	}
}

/**
 * Destructor for the unrolled linked list.
 * This should deallocate all memory associated with the unrolled linked list.
 */
UnrolledLL::~UnrolledLL() {
	uNode* current = head;
	uNode* next;

	while (current != nullptr) {
		next = current->next;
		delete current;
		current = next;
	}

	head = nullptr;
}

/**
 * Iterate through the unrolled linked list.
 * Simply iterate through the unrolled linked list and access each element.
 */
void UnrolledLL::iterate_ullist() {
    /* Your code here */
	/*
	uNode *curr = head;
	for(int i=0; i<len; i++){
		int offset = 0;
		while(((curr->datagrp)+offset) != nullptr){
			int num = *((curr->datagrp)+offset);
			offset++;
		}
		curr = curr->next;
	}
	*/

	uNode *curr = head;
	while(curr != nullptr){
		int offset = 0;
		//while(offset < curr->blksize){
		for(int i=0; i<curr->blksize; i++){
			int num = *((curr->datagrp)+i);
		}
		curr = curr->next;
	}
}
