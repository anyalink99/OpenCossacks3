unit GB007F524C;
interface
type
TG = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  G1C: Single;
  G20: Single;
  G24: Single;
end;
TH = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TG;
  F48: TG;
  F4C: TG;
  F50: TG;
  Pad1: array[0..$138-$54-1] of Byte;
  H138: Single; H13C: Single; H140: Single;
  H144: Single; H148: Single; H14C: Single;
  Pad2: array[0..$1C0-$150-1] of Byte;
  H1C0: Single; H1C4: Single; H1C8: Single;
end;
TV007F524C = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TH;
  procedure sub_007F524C(const Name: AnsiString; var X, Y, Z: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TV007F524C.sub_007F524C(const Name: AnsiString; var X, Y, Z: Single);
begin
  if dep_0040BE30(Name, 'Position') then
  begin
    X := F14.F44.G1C;
    Y := F14.F44.G20;
    Z := F14.F44.G24;
  end
  else if dep_0040BE30(Name, 'Scale') then
  begin
    X := F14.F50.G1C;
    Y := F14.F50.G20;
    Z := F14.F50.G24;
  end
  else if dep_0040BE30(Name, 'Direction') then
  begin
    X := F14.F48.G1C;
    Y := F14.F48.G20;
    Z := F14.F48.G24;
  end
  else if dep_0040BE30(Name, 'Up') then
  begin
    X := F14.F4C.G1C;
    Y := F14.F4C.G20;
    Z := F14.F4C.G24;
  end
  else if dep_0040BE30(Name, 'StartPosition') then
  begin
    X := F14.H138;
    Y := F14.H13C;
    Z := F14.H140;
  end
  else if dep_0040BE30(Name, 'EndPosition') then
  begin
    X := F14.H144;
    Y := F14.H148;
    Z := F14.H14C;
  end
  else if dep_0040BE30(Name, 'AxisAlignedToCamRot') then
  begin
    X := F14.H1C0;
    Y := F14.H1C4;
    Z := F14.H1C8;
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;
end.
