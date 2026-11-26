unit GB0074DC30;
//sym TXResource.SetWaterLibraryFileName
interface
type
TF = class(TObject)
  procedure dep_00851FEC(const S: AnsiString);
end;
TG = class(TObject)
  Pad: array[0..$28-5] of Byte;
  F28: TF;
end;
TXResource = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: AnsiString;
  Pad2: array[0..$38-$10-1] of Byte;
  F38: AnsiString;
  function dep_0075380C: TG;
  procedure SetWaterLibraryFileName(const Value: AnsiString);
end;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TF.dep_00851FEC(const S: AnsiString); begin end;
function TXResource.dep_0075380C: TG; begin Result := nil; end;
procedure TXResource.SetWaterLibraryFileName(const Value: AnsiString);
begin
  if dep_004C3618(FC + Value) then begin
    if dep_0075380C <> nil then
      dep_0075380C.F28.dep_00851FEC(FC + Value);
    F38 := Value;
  end;
end;
end.
