#include "LinkedList.h"
#include <stdlib.h>

List* createList()
{
	List* lp = malloc(sizeof(List));
	lp->head = NULL;
	lp->tail = NULL;
	lp->size = 0;
	
	return lp;
}


void addToList(List* lp, void* data)
{
	Node* node = malloc(sizeof(Node));
	node->data = data;
	(*node).next = NULL;
	node->prev = NULL;

	if (lp->head == NULL)
	{
		lp->head = node; 
	}
	else
	{
		node->prev = lp->tail;
		lp->tail->next = node;
	}

	lp->tail = node;
	lp->size++;
}

void removeFromList(List* lp, void* data)
{
	Node* current = lp->head;
	while (current != NULL)
	{
		if (current->data == data)
		{
			break;
		}
	}

	if (current != NULL)
	{
		current->prev->next == current->next;

		if (current != lp->tail)
		{
			current->next->prev = current->prev;
		}
		else 
		{
			lp->tail = current->prev;
		}

		if (current == lp->head)
		{
			lp->head = current->next;
		}
		
	}


}
