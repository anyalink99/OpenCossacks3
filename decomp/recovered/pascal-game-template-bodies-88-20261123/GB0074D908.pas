unit GB0074D908;
interface
type
TB = class(TObject)
  procedure dep_00870B7C(const S: AnsiString);
end;
TA = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TB;
end;
TXResource = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  Pad1: array[0..$68-$10-1] of Byte;
  F68: TA;
  Pad2: array[0..3] of Byte;
  F70: AnsiString;
  procedure SetButtonCollectionMaterialFileName(const Value: AnsiString);
end;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
procedure TB.dep_00870B7C(const S: AnsiString); begin end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TXResource.SetButtonCollectionMaterialFileName(const Value: AnsiString);
begin
  if dep_004C3618(FC + Value) then begin
    F68.F1C.dep_00870B7C(FC + Value);
    F70 := Value;
  end;
end;
end.
