unit GB00753FEC;
interface
type
T148 = class(TObject)
  Pad0: array[0..$74-4-1] of Byte;
  F74: AnsiString;
  procedure dep_005D3260(const S: AnsiString);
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
  procedure SetPHDRShaderLibFileName(const Value: AnsiString);
end;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
procedure T148.dep_005D3260(const S: AnsiString); begin end;
function T14.dep_007101F0: TW; begin Result := nil; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TXResource.SetPHDRShaderLibFileName(const Value: AnsiString);
begin
  if dep_004C3618(FC + Value) then
  begin
    F14.dep_007101F0.F148.dep_005D3260(FC + Value);
    F14.dep_007101F0.F148.F74 := Value;
  end;
end;
end.
