unit GB0074E274;
interface
type
TB = class(TObject)
  procedure dep_00807980(const S: AnsiString);
end;
TA = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TB;
end;
TXResource = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  Pad1: array[0..$184-$10-1] of Byte;
  F184: AnsiString;
  function dep_0074E670: TA;
  procedure SetRiverDecalManagerFileName(const Value: AnsiString);
end;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
procedure TB.dep_00807980(const S: AnsiString); begin end;
function TXResource.dep_0074E670: TA; begin Result := nil; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TXResource.SetRiverDecalManagerFileName(const Value: AnsiString);
begin
  if dep_004C3618(FC + Value) then begin
    dep_0074E670.F24.dep_00807980(FC + Value);
    F184 := Value;
  end;
end;
end.
