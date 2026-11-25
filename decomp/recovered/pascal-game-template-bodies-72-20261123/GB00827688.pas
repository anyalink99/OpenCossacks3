unit GB00827688;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW00827688_0 = class;
TW00827688_1 = class;
TV00827688 = class;
TW00827688_3 = class;
TW00827688_4 = class;
TRA = record Pad0: array[0..$63] of Byte; F64: TW00827688_4; end;
TMP00827688_28 = procedure(const P0: TRA; P1: TObject) of object;
TW00827688_5 = class;
TW00827688_6 = class;
TW00827688_7 = class;
TW00827688_8 = class;
TW00827688_0 = class(TObject)
  Pad0: array[0..395] of Byte;
  F190: TW00827688_1;
end;
TW00827688_1 = class(TObject)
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
TV00827688 = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: TW00827688_0;
  Pad1: array[0..335] of Byte;
  F1AC: TW00827688_6;
  procedure sub_00827688(const A: TRA);
end;
TW00827688_3 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: TW00827688_4;
end;
TW00827688_4 = class(TObject)
  procedure dep_0088F244(P0: TObject; const P1: TRA);
  procedure dep_0088F1B8(P0: TObject; const P1: TRA; P2: TObject);
end;
TW00827688_5 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
TW00827688_6 = class(TObject)
  F4: TW00827688_5;
end;
TW00827688_7 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  procedure dep_0089E0F0(P0: Integer);
end;
TW00827688_8 = class(TObject)
  F4: TW00827688_7;
  Pad0: array[0..31] of Byte;
  F28: TMP00827688_28;
end;
var dep_008FA700: Integer;
var dep_008FA6FC: Integer;
implementation
function TW00827688_1.dep_0085ABF8: Integer;
begin Result := 0; end;
function TW00827688_1.dep_0085AF74(P0: Integer): Integer;
begin Result := 0; end;
procedure TW00827688_1.dep_0085B184(P0: Integer);
begin end;
function TW00827688_1.dep_0085AAE4: Boolean;
begin Result := False; end;
procedure TW00827688_1.dep_0085AB7C(P0: Byte);
begin end;
procedure TW00827688_4.dep_0088F244(P0: TObject; const P1: TRA);
begin end;
procedure TW00827688_4.dep_0088F1B8(P0: TObject; const P1: TRA; P2: TObject);
begin end;
procedure TW00827688_7.dep_0089E0F0(P0: Integer);
begin end;
procedure TV00827688.sub_00827688(const A: TRA);
var S4: Integer; S8: Integer; SC: Byte; S10: Integer; L0: TW00827688_1; I: Integer; It: TW00827688_8;
begin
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
  Inc(dep_008FA700, F1AC.F4.FC);
  for I := F1AC.F4.FC - 1 downto 0 do
    if TW00827688_8(PA4(F1AC.F4.F8)^[I]).F4.FC > 0 then begin
      Inc(dep_008FA6FC);
      It := TW00827688_8(PA4(F1AC.F4.F8)^[I]);
      It.F28(A, It);
      It.F4.dep_0089E0F0(0);
    end;
  if S8 <> 0 then A.F64.dep_0088F244(F58.F190, A);
  if S4 <> 0 then begin
    F58.F190.F84 := S10;
    F58.F190.dep_0085AB7C(SC);
    A.F64.dep_0088F1B8(F58.F190, A, Self);
  end;
end;
end.
