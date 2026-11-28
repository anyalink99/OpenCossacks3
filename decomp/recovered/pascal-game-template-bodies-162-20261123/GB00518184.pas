unit GB00518184;
interface
type
TX = class(TObject)
  Pad4: array[0..$34-5] of Byte;
  F34, F38, F3C: Integer;
  procedure M(P: Pointer);
end;
procedure dep_005181A0(A, B, C, D: Integer; E: Pointer);
implementation
procedure dep_005181A0(A, B, C, D: Integer; E: Pointer); begin end;
procedure TX.M(P: Pointer);
begin
  repeat
  dep_005181A0(F34, F38, F3C, 0, P);
  until True;
end;
end.
