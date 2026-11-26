unit GB0088B090;
interface
type
TS = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Byte;
  F31: Byte;
  F32: Byte;
  Pad1: array[0..$48-$33-1] of Byte;
  F48: Byte;
  procedure sub_0088B090(const N: AnsiString; var R: AnsiString);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
procedure dep_00888AD0(B: Byte; var S: AnsiString);
procedure dep_00888B20(B: Byte; var S: AnsiString);
procedure dep_00888B70(B: Byte; var S: AnsiString);
procedure dep_00888BC0(B: Byte; var S: AnsiString);
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure dep_00888AD0(B: Byte; var S: AnsiString); begin end;
procedure dep_00888B20(B: Byte; var S: AnsiString); begin end;
procedure dep_00888B70(B: Byte; var S: AnsiString); begin end;
procedure dep_00888BC0(B: Byte; var S: AnsiString); begin end;
procedure TS.sub_0088B090(const N: AnsiString; var R: AnsiString);
begin
  if dep_0040BE30(N, 'VelocityMode') then dep_00888AD0(F30, R)
  else if dep_0040BE30(N, 'DispersionMode') then dep_00888B20(F32, R)
  else if dep_0040BE30(N, 'ProgressMode') then dep_00888B70(F48, R)
  else if dep_0040BE30(N, 'PositionMode') then dep_00888BC0(F31, R)
  else R := '';
end;
end.
