unit GB0056A5FC;
interface
procedure sub_0056A5FC(A, B: Pointer);
procedure dep_0056A168(A, B: Pointer; C: Pointer);
implementation
procedure dep_0056A168(A, B: Pointer; C: Pointer);
begin end;
procedure sub_0056A5FC(A, B: Pointer);
begin dep_0056A168(A, B, nil); end;
end.
