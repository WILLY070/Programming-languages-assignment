program arraydemo;

var
  arr: array[1..5] of string;
  i: integer;

begin
  arr[1] := 'Alex';
  arr[2] := 'Joseph';
  arr[3] := 'Abdala';
  arr[4] := 'Jane';
  arr[5] := 'jesicca';

  for i:= 1 to 5 do
  begin
    writeln(arr[i]);
  end;
ReadLn;

end.

