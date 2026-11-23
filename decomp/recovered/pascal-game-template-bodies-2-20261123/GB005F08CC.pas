unit GB005F08CC;
interface
procedure sub_005F08CC(A, B: Pointer);
procedure dep_005F07A4(A, B: Pointer; C: Pointer);
implementation
procedure dep_005F07A4(A, B: Pointer; C: Pointer);
begin end;
procedure sub_005F08CC(A, B: Pointer);
begin dep_005F07A4(A, B, nil); end;
end.
