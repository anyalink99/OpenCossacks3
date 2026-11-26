unit GB006D75B8;
interface
type
TS = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: AnsiString;
  Pad1: array[0..$48-$14-1] of Byte;
  F48: Byte;
  Pad2: array[0..6] of Byte;
  F50: Byte;
  Pad3: array[0..6] of Byte;
  F58: Byte;
  procedure sub_006D75B8(const N: AnsiString; var R: AnsiString);
end;
var dep_008FA4D4: array[0..255] of AnsiString;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TS.sub_006D75B8(const N: AnsiString; var R: AnsiString);
begin
  if dep_0040BE30(N, 'KeyEff') then R := F10
  else if dep_0040BE30(N, 'ConditRaceTag') then R := dep_008FA4D4[F48]
  else if dep_0040BE30(N, 'ConditPlrName') then R := dep_008FA4D4[F50]
  else if dep_0040BE30(N, 'ConditBasName') then R := dep_008FA4D4[F58]
  else R := '';
end;
end.
