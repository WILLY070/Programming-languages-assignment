#include <stdio.h>
#include <stdlib.h>

//define a node structure
struct Node{
    int data;
    struct Node*next;
};


int main()
{
    //declare three pointers to Node
    struct Node*head=NULL;//NULL because we have not allocated memory yet
    struct Node*second=NULL;
    struct Node*third=NULL;
    //Allocate memory for the nodes
    head=(struct Node*)malloc(sizeof(struct Node));
    second=(struct Node*)malloc(sizeof(struct Node));
    third=(struct Node*)malloc(sizeof(struct Node));
    //Assigning data and linking nodes
    head->data =20;
    head->next =second;
    second->data =30;
    second->next =third;
    third->data =40;
    third->next =NULL;
    //To traverse the linked list create a temporary pointer
    struct Node*temp=head;
    printf("Linked list elements: ");
    while(temp!=NULL){
        printf("%d ",temp->data);
        temp=temp->next;
    }
    printf("NULL\n");
    //YOU HAVE TO FREE ALLOCATED MEMORY
    free(head);
    free(second);
    free(third);
    return 0;
}
