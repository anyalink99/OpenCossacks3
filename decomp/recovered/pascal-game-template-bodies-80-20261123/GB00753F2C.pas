unit GB00753F2C;
interface
type
T6C = class(TObject)
  procedure dep_004F1A78(const S: AnsiString);
end;
T148 = class(TObject)
  Pad0: array[0..$6C-4-1] of Byte;
  F6C: T6C;
  F70: AnsiString;
end;
TW = class(TObject)
  Pad0: array[0..$148-4-1] of Byte;
  F148: T148;
end;
T14 = class(TObject)
  function dep_007101F0: TW;
end;
TXResource = class(TObject)
  Pad0: array[0..$C-4-1] of Byte;
  FC: AnsiString;
  Pad1: array[0..3] of Byte;
  F14: T14;
  procedure SetPHDRMaterialLibraryFileName(const Value: AnsiString);
end;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
procedure T6C.dep_004F1A78(const S: AnsiString); begin end;
function T14.dep_007101F0: TW; begin Result := nil; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TXResource.SetPHDRMaterialLibraryFileName(const Value: AnsiString);
begin
  if dep_004C3618(FC + Value) then
  begin
    F14.dep_007101F0.F148.F6C.dep_004F1A78(FC + Value);
    F14.dep_007101F0.F148.F70 := Value;
  end;
end;
end.
