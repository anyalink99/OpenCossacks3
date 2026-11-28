unit GB004C32FC;
interface
type
TS = class(TObject)
end;
TS1 = class(TS)
  constructor dep_004A1B78(const S: AnsiString; Mode: Word);
end;
TS2 = class(TS)
  constructor dep_0042817C(const S: AnsiString; Mode: Word);
end;
TS1C = class of TS1;
TS2C = class of TS2;
TH = class(TObject)
  function dep_004C398C(const FN: AnsiString; Mode: Word; B: Boolean): TS;
end;
TFn = function(const FN: AnsiString; Mode: Word; B: Boolean): TS;
var
  dep_008F4D3C: TFn;
  dep_008F4D48: TH;
  dep_004A1558: TS1C;
  dep_00422C0C: TS2C;
function dep_0040D0A4(const S: AnsiString): AnsiString;
procedure dep_004C322C(const S: AnsiString);
function dep_004A17E8(const S: AnsiString): AnsiString;
function dep_008CECB0(const S: AnsiString): AnsiString;
function sub_004C32FC(const FN: AnsiString; Mode: Word; B: Boolean): TS;
implementation
constructor TS1.dep_004A1B78(const S: AnsiString; Mode: Word); begin end;
constructor TS2.dep_0042817C(const S: AnsiString; Mode: Word); begin end;
function TH.dep_004C398C(const FN: AnsiString; Mode: Word; B: Boolean): TS; begin Result := nil; end;
function dep_0040D0A4(const S: AnsiString): AnsiString; begin end;
procedure dep_004C322C(const S: AnsiString); begin end;
function dep_004A17E8(const S: AnsiString): AnsiString; begin end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin end;
function sub_004C32FC(const FN: AnsiString; Mode: Word; B: Boolean): TS;
begin
  Result := nil;
  try
    if Assigned(dep_008F4D3C) then
      Result := dep_008F4D3C(FN, Mode, B);
    if Result = nil then begin
      if dep_008F4D48 <> nil then
        Result := dep_008F4D48.dep_004C398C(FN, Mode, B);
      if Result = nil then begin
        if Mode and 1 <> 0 then
          dep_004C322C(dep_0040D0A4(FN));
        if B then
          Result := dep_004A1558.dep_004A1B78(dep_004A17E8(FN), Mode)
        else
          Result := dep_00422C0C.dep_0042817C(dep_004A17E8(FN), Mode);
      end;
    end;
  except
    Result.Free;
    Result := nil;
  end;
  if Result = nil then
    dep_008CECB0('CreateFileStream: ' + FN);
end;
end.
