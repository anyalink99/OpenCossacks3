unit GB00804394;
interface
type
TM = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: AnsiString;
end;
TOb = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TM;
  Pad1: array[0..$DBF4-$A4-1] of Byte;
  FDBF4: Byte;
  Pad2: array[0..$DC18-$DBF5-1] of Byte;
  FDC18: AnsiString;
end;
TS = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TOb;
  procedure sub_00804394(const N: AnsiString; var R: AnsiString);
end;
var dep_008FA678: array[0..255] of AnsiString;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TS.sub_00804394(const N: AnsiString; var R: AnsiString);
begin
  if dep_0040BE30(N, 'MarkStyle') then R := dep_008FA678[F14.FDBF4]
  else if dep_0040BE30(N, 'LibMaterialName') then R := F14.FA0.F3C
  else if dep_0040BE30(N, 'AnimNameOnly') then R := F14.FDC18
  else R := '';
end;
end.
