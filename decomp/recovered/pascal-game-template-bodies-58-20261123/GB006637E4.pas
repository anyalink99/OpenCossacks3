unit GB006637E4;
interface
type
TW006637E4_0 = class;
TW006637E4_1 = ^TW006637E4_1R;
TW006637E4_2 = class;
TW006637E4_3 = ^TW006637E4_3R;
TW006637E4_0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW006637E4_2;
end;
TW006637E4_1R = record
  F0: Integer;
end;
TW006637E4_2 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Integer;
  F34: Integer;
end;
TW006637E4_3R = record
  F0: Integer;
end;
TV006637E4 = class(TObject) procedure sub_006637E4(A: Integer; B: Integer; var S0: Integer; var S1: Integer; S2: Integer); end;
function dep_00705944: Integer;
function dep_007060D8(P0: Integer; P1: Integer): TW006637E4_0;
implementation
function dep_00705944: Integer;
begin Result := 0; end;
function dep_007060D8(P0: Integer; P1: Integer): TW006637E4_0;
begin Result := nil; end;
procedure TV006637E4.sub_006637E4(A: Integer; B: Integer; var S0: Integer; var S1: Integer; S2: Integer);
var T0: TW006637E4_0;
begin
  T0 := dep_007060D8(dep_00705944, S2);
  if T0 = nil then Exit;
  S1 := T0.F14.F30;
  S0 := T0.F14.F34;
end;
end.
