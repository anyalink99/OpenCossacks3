unit GB008CC754;
interface
type
TY = class(TObject)
  F4: Integer;
end;
TX = class(TObject)
  Pad0: array[0..919] of Byte;
  F39C: Integer;
  F3A0: Integer;
  Pad1: array[0..11] of Byte;
  F3B0: Integer;
  Pad2: array[0..3] of Byte;
  F3B8: Boolean;
  F3B9: Boolean;
  procedure dep_00478FCC;
  procedure sub_008CC754(P: TY);
end;
implementation
procedure TX.dep_00478FCC; begin end;
procedure TX.sub_008CC754(P: TY);
begin
  if F39C > 0 then
  begin
    Dec(F39C);
    if F3A0 = P.F4 then F3B9 := False;
    if F39C = 0 then
    begin
      F3B0 := 0;
      F3B8 := False;
      dep_00478FCC;
    end;
  end;
end;
end.
