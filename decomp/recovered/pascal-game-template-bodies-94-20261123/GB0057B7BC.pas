unit GB0057B7BC;
interface
type
TA = class(TObject)
  procedure dep_004768D4(B: Byte);
end;
TX = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TA;
  Pad1: array[0..$E0-$60-1] of Byte;
  FE0: Boolean;
  procedure sub_0057B7BC;
end;
implementation
procedure TA.dep_004768D4(B: Byte); begin end;
procedure TX.sub_0057B7BC;
begin
  if (F5C <> nil) and FE0 then
    F5C.dep_004768D4(3);
end;
end.
