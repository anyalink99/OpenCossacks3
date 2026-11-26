unit GB00736748;
interface
type
TY = class(TObject)
  function dep_00718138: AnsiString;
end;
TXRecordManager = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: TY;
  Pad1: array[0..$148-$74-1] of Byte;
  F148: AnsiString;
  function M13: AnsiString;
end;
implementation
function TY.dep_00718138: AnsiString; begin end;
function TXRecordManager.M13: AnsiString;
begin
  if F148 <> '' then
    Result := F148
  else
    Result := F70.dep_00718138;
end;
end.
