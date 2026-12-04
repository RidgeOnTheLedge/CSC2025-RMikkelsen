#include <stdio.h>
#include <stdlib.h>
#include "LinkedList.h"

typedef struct {
	int num;
} Integer;

int main()
{
	List* lp = createList();
	printf("Pointer to list: %p\n", lp);



	for (int i = 0; i < 3; i++)
	{
		Integer* num = malloc(sizeof(Integer));
		num->num = i;
		addToList(lp, num);
	}


	Node* current = lp->head;
	
	while (current != NULL)
	{
		printf("Number is : %d\n", ((Integer*)(current->data))->num);
		current = current->next;
	}
}