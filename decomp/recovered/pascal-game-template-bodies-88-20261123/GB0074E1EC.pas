unit GB0074E1EC;
//sym TXResource.SetDecalSetListFileName
interface
type
TF = class(TObject)
  procedure dep_00806DC0(const S: AnsiString);
end;
TG = class(TObject)
  Pad: array[0..$20-5] of Byte;
  F20: TF;
end;
TXResource = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: AnsiString;
  function dep_0074E670: TG;
  procedure SetDecalSetListFileName(const Value: AnsiString);
end;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TF.dep_00806DC0(const S: AnsiString); begin end;
function TXResource.dep_0074E670: TG; begin Result := nil; end;
procedure TXResource.SetDecalSetListFileName(const Value: AnsiString);
begin
  if dep_004C3618(FC + Value) then begin
    dep_0074E670.F20.dep_00806DC0(FC + Value);
    SetDecalSetListFileName(Value);
  end;
end;
end.
