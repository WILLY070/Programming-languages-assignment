program singlylinkedlist;

type
    PNode = ^Node;
    Node = record
        data: integer;
        next: PNode;
    end;

var
    head: PNode;

// Create a new node
function CreateNode(value: integer): PNode;
var
    newNode: PNode;
begin
    new(newNode);
    newNode^.data := value;
    newNode^.next := nil;
    CreateNode := newNode;
end;

// Insert at beginning
procedure InsertBegin(value: integer);
var
    newNode: PNode;
begin
    newNode := CreateNode(value);
    newNode^.next := head;
    head := newNode;
end;

// Insert at end
procedure InsertEnd(value: integer);
var
    newNode, temp: PNode;
begin
    newNode := CreateNode(value);

    if head = nil then
        head := newNode
    else
    begin
        temp := head;
        while temp^.next <> nil do
            temp := temp^.next;
        temp^.next := newNode;
    end;
end;

// Delete a node by value
procedure DeleteNode(value: integer);
var
    temp, prev: PNode;
begin
    if head = nil then
    begin
        writeln('List is empty.');
        exit;
    end;

    temp := head;
    prev := nil;

    // If head node is the one to delete
    if temp^.data = value then
    begin
        head := head^.next;
        dispose(temp);
        exit;
    end;

    // Search for the node
    while (temp <> nil) and (temp^.data <> value) do
    begin
        prev := temp;
        temp := temp^.next;
    end;

    // If not found
    if temp = nil then
    begin
        writeln('Value not found.');
        exit;
    end;

    // Disconnect and delete
    prev^.next := temp^.next;
    dispose(temp);
end;

// Display list
procedure DisplayList;
var
    temp: PNode;
begin
    temp := head;

    if temp = nil then
    begin
        writeln('List is empty.');
        exit;
    end;

    writeln('Linked List: ');
    while temp <> nil do
    begin
        write(temp^.data, ' -> ');
        temp := temp^.next;
    end;
    writeln('NULL');
end;

// Main Program
begin
    head := nil;

    InsertBegin(10);
    InsertBegin(20);
    InsertEnd(30);
    InsertEnd(40);

    DisplayList;

    DeleteNode(20);
    writeln('After deleting 20:');
    DisplayList;

    DeleteNode(10);
    writeln('After deleting 10:');
    DisplayList;

end.


