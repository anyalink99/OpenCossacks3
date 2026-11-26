unit GB00800A58;
//sym TX.sub_00800A58
interface
type
TC = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18, F1C, F20, F24: Single;
end;
TA = class(TObject)
  Pad: array[0..$C4-5] of Byte;
  FC4: TC;
  FC8: TC;
end;
TX = class(TObject)
  Pad: array[0..$14-5] of Byte;
  F14: TA;
  procedure sub_00800A58(const Name: AnsiString; var R, G, B, A: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_00800A58(const Name: AnsiString; var R, G, B, A: Single);
begin
  if dep_0040BE30(Name, 'LowAtmColor') then
  begin
    R := F14.FC4.F18; G := F14.FC4.F1C; B := F14.FC4.F20; A := F14.FC4.F24;
  end
  else if dep_0040BE30(Name, 'HighAtmColor') then
  begin
    R := F14.FC8.F18; G := F14.FC8.F1C; B := F14.FC8.F20; A := F14.FC8.F24;
  end
  else begin
    R := 0; G := 0; B := 0; A := 0;
  end;
end;
end.
