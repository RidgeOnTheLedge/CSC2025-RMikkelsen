#include <stdio.h>
#include <stdlib.h>
#define ARR_SIZE	5

typedef struct person
{
	char fname[10];
	char lname[10];
	int age;
} Person;

void printArr(int array[], int arr_size)
{
	for (int i = 0; i < arr_size; i++)
	{
		printf("%d\n", array[i]);
	}
}

void printPerson(Person person)
{
	printf("\n\n\n%s", (person).fname);
}

void printPersonP(Person* person)
{
	printf("\n\n\n%s", person->fname);
}


void printParr(int* arr, int arr_size)
{
	int* temp = arr;
	int i = 0;
	while (i < arr_size)
	{
		printf("%d ", *(temp + i));
		i++;
	}
}

void main()
{


	Person* person1 = malloc(sizeof(person1));
	Person person2;

	int arr[ARR_SIZE];	

	for (int i = 0; i < ARR_SIZE; i++)
	{
		arr[i] = i;
	}
	
	printParr(arr, ARR_SIZE);

	printf("\nEnter First Name: ");

	scanf_s("%s", (*person1).fname, 10);

	printf("Enter Last Name: ");

	scanf_s("%s", (*person1).lname, 10);

	printf("%s %s", person1->fname, person1->lname);

	printPerson(*person1);
	printPersonP(&person1);

	free(person1);
}
