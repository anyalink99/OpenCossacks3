unit GB0056DDDC;
{$G+}
interface
uses GC0056DDDC;
type
TW0056DDDC_0 = class;
TW0056DDDC_1 = class;
TW0056DDDC_2 = class;
TW0056DDDC_3 = class;
TV0056DDDC = class;
TW0056DDDC_0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0056DDDC_3;
end;
TW0056DDDC_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW0056DDDC_2;
end;
TW0056DDDC_2 = class(TObject)
  function dep_005151E8: TW0056DDDC_0;
end;
TW0056DDDC_3 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TV0056DDDC = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12(P0: TObject); virtual;
  procedure dep_00515C80(P0: TObject; P1: Integer);
  procedure sub_0056DDDC(A: TW0056DDDC_1);
end;
TC0056D748 = class(TW0056DDDC_3) end;
implementation
function TW0056DDDC_2.dep_005151E8: TW0056DDDC_0;
begin Result := nil; end;
procedure TV0056DDDC.V0;
begin end;
procedure TV0056DDDC.V1;
begin end;
procedure TV0056DDDC.V2;
begin end;
procedure TV0056DDDC.V3;
begin end;
procedure TV0056DDDC.V4;
begin end;
procedure TV0056DDDC.V5;
begin end;
procedure TV0056DDDC.V6;
begin end;
procedure TV0056DDDC.V7;
begin end;
procedure TV0056DDDC.V8;
begin end;
procedure TV0056DDDC.V9;
begin end;
procedure TV0056DDDC.V10;
begin end;
procedure TV0056DDDC.V11;
begin end;
procedure TV0056DDDC.V12(P0: TObject);
begin end;
procedure TV0056DDDC.dep_00515C80(P0: TObject; P1: Integer);
begin end;
procedure TV0056DDDC.sub_0056DDDC(A: TW0056DDDC_1);
var L0: TW0056DDDC_0; L1: Integer;
begin
  L0 := A.F18.dep_005151E8;
  if L0 = nil then Exit;
  if not (L0.F14 is TC0056D748) then Exit;
  V12(A);
  L1 := dep_009031AC(-1, L0.F14.F8);
  dep_009031BC(L1, 0);
  dep_00515C80(A, L1);
end;
end.
