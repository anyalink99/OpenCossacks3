unit GB00825FE0;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW00825FE0_0 = class;
TW00825FE0_1 = class;
TV00825FE0 = class;
TW00825FE0_3 = class;
TW00825FE0_4 = class;
TRA = packed record Pad0: array[0..$63] of Byte; F64: TW00825FE0_4; Pad1: array[0..$102-$68-1] of Byte; F102: Boolean; end;
TMP00825FE0_28 = procedure(const P0: TRA; P1: TObject) of object;
TW00825FE0_5 = class;
TW00825FE0_6 = class;
TW00825FE0_7 = class;
TW00825FE0_8 = class;
TW00825FE0_0 = class(TObject)
  Pad0: array[0..395] of Byte;
  F190: TW00825FE0_1;
end;
TW00825FE0_1 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Boolean;
  Pad1: array[0..79] of Byte;
  F81: Byte;
  Pad2: array[0..1] of Byte;
  F84: Integer;
  function dep_0085ABF8: Integer;
  function dep_0085AF74(P0: Integer): Integer;
  procedure dep_0085B184(P0: Integer);
  procedure dep_0085AB7C(P0: Byte);
  function dep_0085AAE4: Boolean;
end;
TV00825FE0 = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: TW00825FE0_0;
  Pad1: array[0..327] of Byte;
  F1A4: TW00825FE0_6;
  procedure sub_00825FE0(const A: TRA);
end;
TW00825FE0_3 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: TW00825FE0_4;
end;
TW00825FE0_4 = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  F8C: set of 0..7;
  Pad1: array[0..$128-$8D-1] of Byte;
  F128: Byte;
  Pad2: array[0..2] of Byte;
  F12C: Single;
  procedure dep_0088F0E0(P0: Integer; P1: Boolean);
  procedure dep_0088FB34(P0: Byte; P1: Single);
  procedure dep_0088F244(P0: TObject; const P1: TRA);
  procedure dep_0088F1B8(P0: TObject; const P1: TRA; P2: TObject);
end;
TW00825FE0_5 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
TW00825FE0_6 = class(TObject)
  F4: TW00825FE0_5;
end;
TW00825FE0_7 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  procedure dep_0089E0F0(P0: Integer);
end;
TW00825FE0_8 = class(TObject)
  F4: TW00825FE0_7;
  Pad0: array[0..31] of Byte;
  F28: TMP00825FE0_28;
end;
var dep_008FA700: Integer;
var dep_008FA6FC: Integer;
implementation
function TW00825FE0_1.dep_0085ABF8: Integer;
begin Result := 0; end;
function TW00825FE0_1.dep_0085AF74(P0: Integer): Integer;
begin Result := 0; end;
procedure TW00825FE0_1.dep_0085B184(P0: Integer);
begin end;
function TW00825FE0_1.dep_0085AAE4: Boolean;
begin Result := False; end;
procedure TW00825FE0_1.dep_0085AB7C(P0: Byte);
begin end;
procedure TW00825FE0_4.dep_0088F0E0(P0: Integer; P1: Boolean); begin end;
procedure TW00825FE0_4.dep_0088FB34(P0: Byte; P1: Single); begin end;
procedure TW00825FE0_4.dep_0088F244(P0: TObject; const P1: TRA);
begin end;
procedure TW00825FE0_4.dep_0088F1B8(P0: TObject; const P1: TRA; P2: TObject);
begin end;
procedure TW00825FE0_7.dep_0089E0F0(P0: Integer);
begin end;
procedure TV00825FE0.sub_00825FE0(const A: TRA);
var S0: TW00825FE0_8; S4: Integer; S8: Integer; SC: Byte; S10: Integer; S14: Boolean; S18: Single; S1C: Byte; L0: TW00825FE0_1; I: Integer;
begin
  if A.F102 then Exit;
  S14 := 0 in A.F64.F8C;
  S1C := A.F64.F128;
  S18 := A.F64.F12C;
  S4 := F58.F190.dep_0085ABF8;
  S10 := F58.F190.F84;
  SC := F58.F190.F81;
  if S4 <> 0 then A.F64.dep_0088F244(F58.F190, A);
  L0 := F58.F190;
  if L0.F30 and L0.dep_0085AAE4 then S8 := F58.F190.dep_0085AF74(-7) else S8 := 0;
  if S8 <> 0 then begin
    F58.F190.dep_0085B184(-7);
    A.F64.dep_0088F1B8(F58.F190, A, Self);
  end;
  for I := F1A4.F4.FC - 1 downto 0 do
    if TW00825FE0_8(PA4(F1A4.F4.F8)^[I]).F4.FC > 0 then begin
      S0 := TW00825FE0_8(PA4(F1A4.F4.F8)^[I]);
      S0.F28(A, S0);
      S0.F4.dep_0089E0F0(0);
    end;
  if S8 <> 0 then A.F64.dep_0088F244(F58.F190, A);
  if S4 <> 0 then begin
    F58.F190.F84 := S10;
    F58.F190.dep_0085AB7C(SC);
    A.F64.dep_0088F1B8(F58.F190, A, Self);
  end;
  A.F64.dep_0088F0E0(0, S14);
  A.F64.dep_0088FB34(S1C, S18);
end;
end.
