unit GB00511174p;
interface
type
TB = class(TObject)
  procedure dep_004CBF58(A: TObject; B, C: Boolean);
end;
TX = class(TB)
  Pad: array[4..$D7] of Byte;
  FD8: Boolean;
  procedure dep_005116D8(A: TObject; B, C: Boolean);
  procedure sub_00511174(A: TObject; B, C: Boolean);
end;
implementation
procedure TB.dep_004CBF58(A: TObject; B, C: Boolean); begin end;
procedure TX.dep_005116D8(A: TObject; B, C: Boolean); begin end;
procedure TX.sub_00511174(A: TObject; B, C: Boolean);
begin
  if FD8 then dep_005116D8(A, B, C) else dep_004CBF58(A, B, C);
end;
end.
