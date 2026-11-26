unit GB006203CC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TP006203CC = class(TObject)
  Pad: array[0..7] of Byte;
  constructor Create;
end;
{$A1}
TX = class(TP006203CC)
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Integer;
  F1C: Single;
  F20: Single;
  F24: Integer;
  F28: TVec3;
  F34: Single;
  F38: Single;
  F3C: Single;
  F40: Single;
  F44: Single;
  F48: Boolean;
  F49: Boolean;
  F4A: Boolean;
  Pad1: Byte;
  F4C: Integer;
  constructor Create;
end;
{$A8}
function dep_004A2144(X, Y, Z: Single): TVec3;
procedure dep_004A328C(var V: TVec3);
implementation
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
constructor TP006203CC.Create; begin end;
constructor TX.Create;
begin
  inherited Create;
  FC := 0.1;
  F10 := 0.05;
  F20 := 0;
  F14 := 0;
  F18 := 1;
  F1C := 0.01;
  F24 := 1;
  F28 := dep_004A2144(1, 0, 0);
  dep_004A328C(F28);
  F34 := 0;
  F38 := 0.01;
  F3C := 20;
  F40 := 0.95;
  F44 := 1;
  F48 := True;
  F49 := True;
  F4A := True;
  F4C := 0;
end;
end.
