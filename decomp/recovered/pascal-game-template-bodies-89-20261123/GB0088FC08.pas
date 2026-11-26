unit GB0088FC08;
interface
type
TX = class(TObject)
  Pad0: array[0..$138-5] of Byte;
  F138: Cardinal;
  F13C: Word;
  procedure sub_0088FC08(V: Word);
end;
procedure dep_004AFD44(A: Cardinal; V: Word); stdcall;
implementation
procedure dep_004AFD44(A: Cardinal; V: Word); stdcall; begin end;
procedure TX.sub_0088FC08(V: Word);
begin
  if V <> F13C then begin
    F13C := V;
    dep_004AFD44(F138, V);
  end;
end;
end.
