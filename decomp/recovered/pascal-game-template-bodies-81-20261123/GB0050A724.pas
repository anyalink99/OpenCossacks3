unit GB0050A724;
{$G+}
interface
uses GC0050A724;
type
TL = class(TObject)
  function dep_00424DAC(O: TObject): Integer;
  procedure dep_00424BA4(O: TObject);
end;
TD00404544 = class(TL) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TD0050A7EC = class(TObject) constructor dep_0050A7EC; end;
TD0050A7ECC = class of TD0050A7EC;
TS = class(TObject) public
  FPad: array[0..$43] of Byte; F48: Byte;
  procedure dep_0050AC68(Sender: TObject);
  procedure sub_0050A724;
end;
var dep_00902EF8: TL; dep_00902EFC: TObject; dep_00422354: TD00404544C; dep_0050A6B0: TD0050A7ECC;
implementation
function TL.dep_00424DAC(O: TObject): Integer; begin Result := 0; end;
procedure TL.dep_00424BA4(O: TObject); begin end;
constructor TD00404544.dep_00404544; begin end;
constructor TD0050A7EC.dep_0050A7EC; begin end;
procedure TS.dep_0050AC68(Sender: TObject); begin end;
procedure TS.sub_0050A724;
begin
  if F48 = 1 then begin
    if dep_00902EF8 = nil then dep_00902EF8 := dep_00422354.dep_00404544;
    if dep_00902EF8.dep_00424DAC(Self) < 0 then begin
      dep_00902EF8.dep_00424BA4(Self);
      if dep_00902EFC = nil then dep_00902EFC := dep_0050A6B0.dep_0050A7EC;
    end;
  end else if F48 = 2 then
    dep_00900034.F100 := dep_0050AC68;
end;
end.
