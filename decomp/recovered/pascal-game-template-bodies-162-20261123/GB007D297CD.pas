unit GB007D297CD;
interface
type
T8 = class(TObject)
  procedure dep_007CA310(O: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: T8;
  Pad1: array[0..$E0-$C-1] of Byte;
  FE0: TObject;
  procedure sub_007D297C;
end;
implementation
procedure T8.dep_007CA310(O: TObject); begin end;
procedure TX.sub_007D297C;
begin
  repeat
  Self := Self;
  if FE0 <> nil then F8.dep_007CA310(TObject(Integer(FE0) * 1));
  until True;
end;
end.
