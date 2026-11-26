unit GB0075DBC4;
interface
type
TOb = class(TObject)
  Pad0: array[0..$89-5] of Byte;
  F89: Boolean;
  F8A: Boolean;
  F8B: Boolean;
  F8C: Boolean;
  procedure dep_0075CF18;
  procedure dep_0075CF8C;
  procedure dep_0075CFD8;
  procedure dep_0075D024;
end;
TOA = array[0..1000] of TOb;
PTOA = ^TOA;
TL = class(TObject)
  F4: Integer;
  F8: PTOA;
  FC: Integer;
end;
TX = class(TObject)
  F4: TL;
  procedure sub_0075DBC4(B1, B2: Boolean);
end;
implementation
procedure TOb.dep_0075CF18; begin end;
procedure TOb.dep_0075CF8C; begin end;
procedure TOb.dep_0075CFD8; begin end;
procedure TOb.dep_0075D024; begin end;
procedure TX.sub_0075DBC4(B1, B2: Boolean);
var I: Integer; O: TOb;
begin
  for I := 0 to F4.FC - 1 do begin
    O := F4.F8^[I];
    if B1 and O.F89 then O.dep_0075CF18;
    if B2 and O.F8A then O.dep_0075CF8C;
    if B2 and O.F8B then O.dep_0075CFD8;
    if B2 and O.F8C then O.dep_0075D024;
  end;
end;
end.
