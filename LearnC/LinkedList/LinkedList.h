#pragma once

typedef struct node 
{
	void* data;
	struct node* next;
	struct node* prev;
} Node ;

typedef struct
{
	Node* head;
	Node* tail;
	int size;
} List;

List* createList();
void addToList(List* lp, void* data);