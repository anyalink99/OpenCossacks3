unit GB007D4730;
interface
type
TG = class(TObject)
  procedure dep_007CA310(O: TObject);
end;
TX = class(TObject)
  F4: Integer;
  F8: TG;
  Pad0: array[0..$FF-$C-1] of Byte;
  FFF: Byte;
  Pad1: array[0..$118-$100-1] of Byte;
  F118: Pointer;
  F11C: TObject;
  F120: AnsiString;
  procedure dep_007D2144(O: TObject);
  procedure dep_007D1E94(const S: AnsiString; B: Byte);
  procedure dep_007D40E8(var Done: Boolean);
  procedure sub_007D4730(A: Integer; var Done: Boolean);
end;
implementation
procedure TG.dep_007CA310(O: TObject); begin end;
procedure TX.dep_007D2144(O: TObject); begin end;
procedure TX.dep_007D1E94(const S: AnsiString; B: Byte); begin end;
procedure TX.dep_007D40E8(var Done: Boolean); begin end;
procedure TX.sub_007D4730(A: Integer; var Done: Boolean);
begin
  if F11C <> nil then begin
    F120 := '';
    if F118 <> nil then F8.dep_007CA310(TObject(F118));
    dep_007D2144(F11C);
  end;
  if F120 <> '' then begin
    Done := True;
    dep_007D1E94(F120, FFF);
    F120 := '';
  end else
    dep_007D40E8(Done);
end;
end.
