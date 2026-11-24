unit GB0079E360;
interface
type
TV0079E360 = class;
TW0079E360_1 = class;
TW0079E360_2 = class;
TW0079E360_3 = class;
TV0079E360 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW0079E360_1;
  Pad1: array[0..3] of Byte;
  F3C: Single;
  F40: Single;
  F44: Single;
  procedure sub_0079E360;
end;
TW0079E360_1 = class(TObject)
  function dep_0079AF6C: Integer;
  function dep_0079AF38(P0: Integer): TW0079E360_2;
end;
TW0079E360_2 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0079E360_3;
  Pad1: array[0..3] of Byte;
  F1C: Integer;
  Pad2: array[0..103] of Byte;
  F88: Single;
  F8C: Single;
end;
TW0079E360_3 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  Pad1: array[0..3] of Byte;
  F18: Integer;
end;
implementation
function TW0079E360_1.dep_0079AF6C: Integer;
begin Result := 0; end;
function TW0079E360_1.dep_0079AF38(P0: Integer): TW0079E360_2;
begin Result := nil; end;
procedure TV0079E360.sub_0079E360;
var S0: Single; S4: Single; L0: Integer; I1: Integer; T0: TW0079E360_2;
begin
  if F3C > 0.0 then begin
S0 := 0;
S4 := 0;
L0 := F34.dep_0079AF6C;
for I1 := 0 to (L0 - 1) do begin
T0 := F34.dep_0079AF38(I1);
if T0.F1C = 1 then begin
S4 := ((((T0.F14.F10 * T0.F88) * T0.F8C) * T0.F14.F18) + S4);
end else begin
S0 := ((((T0.F14.F10 * T0.F88) * T0.F8C) * T0.F14.F18) + S0);
end;
end;
F44 := ((F3C * S0) / (S0 + S4));
F40 := ((F3C * S4) / (S0 + S4));
end else begin
F44 := 0.0;
F40 := 0.0;
end;
end;
end.
