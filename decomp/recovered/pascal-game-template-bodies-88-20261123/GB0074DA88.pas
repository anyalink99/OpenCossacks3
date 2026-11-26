unit GB0074DA88;
//sym TXResource.SetTileBlockLibraryFileName
interface
type
TF = class(TObject)
  procedure dep_00544950(const S: AnsiString; P: Integer);
end;
TXResource = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: AnsiString;
  Pad2: array[0..$20-$10-1] of Byte;
  F20: TF;
  F24: Integer;
  F28: AnsiString;
  procedure SetTileBlockLibraryFileName(const Value: AnsiString);
end;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TF.dep_00544950(const S: AnsiString; P: Integer); begin end;
procedure TXResource.SetTileBlockLibraryFileName(const Value: AnsiString);
begin
  if dep_004C3618(FC + Value) then begin
    F20.dep_00544950(FC + Value, 0);
    F28 := Value;
  end;
end;
end.
