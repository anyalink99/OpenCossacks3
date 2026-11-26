unit GB0057B7D8;
interface
type
TK = class(TObject)
  procedure dep_004768D4(P: Pointer);
end;
TX = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TK;
  Pad1: array[0..$E0-$60-1] of Byte;
  FE0: Boolean;
  procedure sub_0057B7D8;
end;
implementation
procedure TK.dep_004768D4(P: Pointer); begin end;
procedure TX.sub_0057B7D8;
begin
  if (F5C <> nil) and FE0 then F5C.dep_004768D4(nil);
end;
end.
