# Node class
class Node:
    def __init__(self, data):
        self.data = data
        self.next = None


# Linked List class
class LinkedList:
    def __init__(self):
        self.head = None

    # Insert at beginning
    def insert_begin(self, data):
        new_node = Node(data)
        new_node.next = self.head
        self.head = new_node

    # Insert at end
    def insert_end(self, data):
        new_node = Node(data)

        if self.head is None:
            self.head = new_node
            return

        temp = self.head
        while temp.next:
            temp = temp.next

        temp.next = new_node

    # Delete a node by value
    def delete(self, value):
        temp = self.head

        # If the list is empty
        if temp is None:
            print("List is empty.")
            return

        # If head node is to be deleted
        if temp.data == value:
            self.head = temp.next
            del temp
            return

        # Search for the node to delete
        prev = None
        while temp and temp.data != value:
            prev = temp
            temp = temp.next

        # If value not found
        if temp is None:
            print("Value not found in the list.")
            return

        prev.next = temp.next
        del temp

    # Display list
    def display(self):
        if self.head is None:
            print("List is empty.")
            return

        temp = self.head
        print("Linked List:", end=" ")
        while temp:
            print(temp.data, end=" -> ")
            temp = temp.next
        print("None")

lst = LinkedList()

lst.insert_begin(10)
lst.insert_begin(20)
lst.insert_end(30)
lst.insert_end(40)

lst.display()

lst.delete(20)
print("After deleting 20:")
lst.display()

lst.delete(10)
print("After deleting 10:")
lst.display()
