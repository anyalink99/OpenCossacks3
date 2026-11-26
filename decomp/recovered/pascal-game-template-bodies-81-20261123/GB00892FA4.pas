unit GB00892FA4;
//sym TX.sub_00892FA4
interface
type
TA = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: AnsiString;
end;
TT = class(TObject)
  procedure dep_008944C0(const S: AnsiString);
end;
TX = class(TObject)
  F4: AnsiString;
  Pad0: array[0..$10-9] of Byte;
  F10: TT;
  Pad1: array[0..$1C-$14-1] of Byte;
  F1C: TA;
  procedure sub_00892FA4;
end;
implementation
procedure TT.dep_008944C0(const S: AnsiString); begin end;
procedure TX.sub_00892FA4;
begin
  if F10 <> nil then
    F10.dep_008944C0(F4 + '\' + F1C.F20);
end;
end.
