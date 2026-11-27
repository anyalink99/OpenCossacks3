unit GB007F5130;
interface
type
TE = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TD = class(TObject)
  Pad0: array[0..$E4-5] of Byte;
  FE4: TE;
  Pad1: array[0..3] of Byte;
  FEC: TE;
  Pad2: array[0..3] of Byte;
  FF4: TE;
end;
TA = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TD;
  procedure dep_007F8300(const Name: AnsiString; var R, G, B, A: Single);
  procedure sub_007F5130(const Name: AnsiString; var R, G, B, A: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TA.dep_007F8300(const Name: AnsiString; var R, G, B, A: Single); begin end;
procedure TA.sub_007F5130(const Name: AnsiString; var R, G, B, A: Single);
begin
  if dep_0040BE30(Name, 'StartColor') then
  begin
    R := F14.FE4.F18; G := F14.FE4.F1C; B := F14.FE4.F20; A := F14.FE4.F24;
  end
  else if dep_0040BE30(Name, 'LifeColor') then
  begin
    R := F14.FEC.F18; G := F14.FEC.F1C; B := F14.FEC.F20; A := F14.FEC.F24;
  end
  else if dep_0040BE30(Name, 'EndColor') then
  begin
    R := F14.FF4.F18; G := F14.FF4.F1C; B := F14.FF4.F20; A := F14.FF4.F24;
  end
  else
    dep_007F8300(Name, R, G, B, A);
end;
end.
