unit GB00664A88;
interface
type
TW00664A88_0 = class;
TW00664A88_1 = class;
TW00664A88_2 = class;
TW00664A88_3 = class;
TW00664A88_4 = class;
TW00664A88_5 = class;
TW00664A88_0 = class(TObject)
  Pad0: array[0..347] of Byte;
  F160: Integer;
end;
TW00664A88_1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW00664A88_4;
end;
TW00664A88_2 = class(TObject)
  Pad0: array[0..167] of Byte;
  FAC: TW00664A88_5;
end;
TW00664A88_3 = class(TObject)
  Pad0: array[0..307] of Byte;
  F138: TW00664A88_2;
end;
TW00664A88_4 = class(TObject)
  function dep_007101F0: TW00664A88_3;
end;
TW00664A88_5 = class(TObject)
  function dep_00870AE0(P0: Integer): Integer;
end;
TV00664A88 = class(TObject) procedure sub_00664A88(A: Integer; B: Integer; S0: Integer; S1: Integer); end;
function dep_00705944: TW00664A88_1;
function dep_007060D8(P0: TObject; P1: Integer): TW00664A88_0;
implementation
function TW00664A88_4.dep_007101F0: TW00664A88_3;
begin Result := nil; end;
function TW00664A88_5.dep_00870AE0(P0: Integer): Integer;
begin Result := 0; end;
function dep_00705944: TW00664A88_1;
begin Result := nil; end;
function dep_007060D8(P0: TObject; P1: Integer): TW00664A88_0;
begin Result := nil; end;
procedure TV00664A88.sub_00664A88(A: Integer; B: Integer; S0: Integer; S1: Integer);
var L0: TW00664A88_0;
begin
  L0 := dep_007060D8(dep_00705944, S1);
  if L0 = nil then Exit;
  if dep_00705944.F4C.dep_007101F0.F138.FAC = nil then begin
L0.F160 := -1;
end else begin
L0.F160 := dep_00705944.F4C.dep_007101F0.F138.FAC.dep_00870AE0(S0);
end;
end;
end.
