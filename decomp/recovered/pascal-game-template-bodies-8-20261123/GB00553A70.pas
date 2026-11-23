unit GB00553A70;
interface
var dep_008F620C: TObject;
procedure sub_00553A70;
implementation
procedure sub_00553A70;
begin if dep_008F620C <> nil then begin dep_008F620C.Free; dep_008F620C := nil; end; end;
end.
