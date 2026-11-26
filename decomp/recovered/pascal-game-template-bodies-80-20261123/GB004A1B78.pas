unit GB004A1B78;
interface
type
TD0042817C = class(TObject) constructor dep_0042817C(const FileName: AnsiString; Mode: Word); end;
TD0042817CC = class of TD0042817C;
TP = class(TObject)
  constructor Create;
end;
TOSWDMemoryStream = class(TP)
  Pad0: array[0..$14-4-1] of Byte;
  F14: Word;
  Pad1: array[0..1] of Byte;
  F18: AnsiString;
  F1C: Integer;
  F20: TD0042817C;
  procedure dep_00428498(const FileName: AnsiString);
  procedure dep_00427C84(P: Int64);
  procedure dep_004284EC(A: Integer);
  constructor Create(const FileName: AnsiString; Mode: Word);
end;
var dep_00422C0C: TD0042817CC;
function dep_004A1AC4: Integer;
implementation
constructor TD0042817C.dep_0042817C(const FileName: AnsiString; Mode: Word); begin end;
constructor TP.Create; begin end;
procedure TOSWDMemoryStream.dep_00428498(const FileName: AnsiString); begin end;
procedure TOSWDMemoryStream.dep_00427C84(P: Int64); begin end;
procedure TOSWDMemoryStream.dep_004284EC(A: Integer); begin end;
function dep_004A1AC4: Integer; begin Result := 0; end;
constructor TOSWDMemoryStream.Create(const FileName: AnsiString; Mode: Word);
begin
  F18 := FileName;
  F14 := Mode;
  inherited Create;
  F1C := 0;
  F20 := nil;
  if F18 <> '' then
    if Mode and 1 = 0 then
    begin
      dep_00428498(FileName);
      dep_00427C84(0);
    end
    else
    begin
      F20 := dep_00422C0C.dep_0042817C(FileName, Mode);
      dep_004284EC(dep_004A1AC4);
    end;
end;
end.
