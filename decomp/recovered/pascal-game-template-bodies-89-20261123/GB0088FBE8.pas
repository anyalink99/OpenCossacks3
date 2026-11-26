unit GB0088FBE8;
//SYM TX.sub_0088FBE8
interface
type
TX = class(TObject)
  Pad0: array[0..$138-5] of Byte;
  F138: Integer;
  F13C: Word;
  procedure sub_0088FBE8(V: Integer);
end;
procedure dep_004AFD44(V: Integer; W: Word); stdcall;
implementation
procedure dep_004AFD44(V: Integer; W: Word); stdcall; begin end;
procedure TX.sub_0088FBE8(V: Integer);
begin
  if V <> F138 then begin
    F138 := V;
    dep_004AFD44(V, F13C);
  end;
end;
end.
