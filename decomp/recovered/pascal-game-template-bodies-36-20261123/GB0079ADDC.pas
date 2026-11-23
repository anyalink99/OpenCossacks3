unit GB0079ADDC;
interface
type
TW0079ADDC_0 = class;
TV0079ADDC = class;
TW0079ADDC_2 = class;
TW0079ADDC_0 = class(TObject)
  F4: Integer;
end;
TV0079ADDC = class(TObject)
  F4: TW0079ADDC_2;
  F8: Byte;
  procedure sub_0079ADDC(A: Integer);
end;
TW0079ADDC_2 = class(TObject)
  function dep_0079ACF0: TW0079ADDC_0;
end;
procedure dep_00791F50(P0: TObject);
implementation
function TW0079ADDC_2.dep_0079ACF0: TW0079ADDC_0;
begin Result := nil; end;
procedure dep_00791F50(P0: TObject);
begin end;
procedure TV0079ADDC.sub_0079ADDC(A: Integer);
var T0: TW0079ADDC_0;
begin
  if A = 0 then Exit;
  T0 := F4.dep_0079ACF0;
  T0.F4 := A;
  dep_00791F50(T0);
  F8 := 0;
end;
end.
