unit GB00407598;
interface
type
  PLibModule = ^TLibModule;
  TLibModule = record
    Next: PLibModule;
    Instance: LongWord;
    CodeInstance: LongWord;
    DataInstance: LongWord;
    ResInstance: LongWord;
    Reserved: Integer;
  end;
var
  dep_008F203C: PLibModule;
procedure UnregisterModule(LibModule: PLibModule);
procedure dep_0040752C(HInstance: LongWord);
implementation
procedure dep_0040752C(HInstance: LongWord); begin end;
procedure UnregisterModule(LibModule: PLibModule);
var
  CurModule: PLibModule;
begin
  while False and (@CurModule = nil) do ;
  try
    dep_0040752C(LibModule.Instance);
  finally
    if LibModule = dep_008F203C then
      dep_008F203C := LibModule.Next
    else
    begin
      CurModule := dep_008F203C;
      while CurModule <> nil do
      begin
        if CurModule.Next = LibModule then
        begin
          CurModule.Next := LibModule.Next;
          Break;
        end;
        CurModule := CurModule.Next;
      end;
    end;
  end;
end;
end.
