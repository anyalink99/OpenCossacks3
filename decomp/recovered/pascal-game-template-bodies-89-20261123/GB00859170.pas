//@TS.sub_00859170
unit GB00859170;
interface
type
TQ = class(TObject)
  function dep_004C0F3C(const S: AnsiString): Integer;
end;
TR = class(TObject)
  F4: TQ;
end;
TS = class(TObject)
  F4: TR;
  F8: Integer;
  FC: AnsiString;
  Pad: array[$10..$53] of Byte;
  F54: Integer;
  function sub_00859170: Integer;
end;
implementation
function TQ.dep_004C0F3C(const S: AnsiString): Integer; begin Result := 0; end;
function TS.sub_00859170: Integer;
begin
  if (FC <> '') and (F54 < 0) then begin
    F54 := F4.F4.dep_004C0F3C(FC);
    if F54 < 0 then FC := '';
  end;
  Result := F54;
end;
end.
