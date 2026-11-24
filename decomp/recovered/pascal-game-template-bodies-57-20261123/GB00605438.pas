unit GB00605438;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type TD004AF938 = class(TObject) constructor dep_004AF938(P0: TObject; P1: TObject; P2: TObject; P3: Integer; P4: Integer); end; TD004AF938C = class of TD004AF938;
type TD006047A8 = class(TObject) constructor dep_006047A8(P0: Integer); end; TD006047A8C = class of TD006047A8;
type
TW00605438_10 = class;
TV00605438 = class;
TW00605438_2 = class;
TW00605438_11 = class;
TW00605438_12 = class;
TW00605438_10 = class(TObject)

end;
TV00605438 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00605438_2;
  Pad1: array[0..23] of Byte;
  F30: TD006047A8;
  Pad2: array[0..7] of Byte;
  F3C: TD004AF938;
  F40: TD004AF938;
  F44: TD004AF938;
  Pad3: array[0..15] of Byte;
  F58: Integer;
  procedure sub_00605438;
end;
TW00605438_2 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00604B34(P0: Integer): TW00605438_11;
end;
TW00605438_11 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  Pad1: array[0..3] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  Pad2: array[0..3] of Byte;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
end;
TW00605438_12 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: TObject); virtual;
end;
var dep_004AF4A4: TD004AF938C;
var dep_006040E8: TD006047A8C;
function dep_00402E7C(P0: Integer): TW00605438_10;
procedure dep_00412B18(var P0);
procedure dep_00402EAC(P0: TObject);
implementation
constructor TD006047A8.dep_006047A8(P0: Integer);
begin end;
constructor TD004AF938.dep_004AF938(P0: TObject; P1: TObject; P2: TObject; P3: Integer; P4: Integer);
begin end;
function TW00605438_2.dep_00425DDC: Integer;
begin Result := 0; end;
function TW00605438_2.dep_00604B34(P0: Integer): TW00605438_11;
begin Result := nil; end;
procedure TW00605438_12.V0;
begin end;
procedure TW00605438_12.V1;
begin end;
procedure TW00605438_12.V2(P0: TObject);
begin end;
function dep_00402E7C(P0: Integer): TW00605438_10;
begin Result := nil; end;
procedure dep_00412B18(var P0);
begin end;
procedure dep_00402EAC(P0: TObject);
begin end;
procedure TV00605438.sub_00605438;
var L0: TW00605438_10; S0: TW00605438_10; S4: TW00605438_10; S8: TW00605438_10; SC: TW00605438_10; S10: TW00605438_10; S14: TW00605438_10; S18: TW00605438_10; S1C: TW00605438_10; L1: Integer; I2: Integer; L3: TW00605438_12;
begin
  L0 := TW00605438_10(dep_00402E7C((F14.dep_00425DDC shl 2)));
  S0 := dep_00402E7C((F14.dep_00425DDC shl 2));
  S4 := dep_00402E7C((F14.dep_00425DDC shl 2));
  S8 := dep_00402E7C((F14.dep_00425DDC shl 2));
  SC := dep_00402E7C((F14.dep_00425DDC shl 2));
  S10 := dep_00402E7C((F14.dep_00425DDC shl 2));
  S14 := dep_00402E7C((F14.dep_00425DDC shl 2));
  S18 := dep_00402E7C((F14.dep_00425DDC shl 2));
  S1C := dep_00402E7C((F14.dep_00425DDC shl 2));
  L1 := F14.dep_00425DDC;
  for I2 := 0 to (L1 - 1) do begin
PA4(L0)^[I2] := F14.dep_00604B34(I2).FC;
PA4(S0)^[I2] := F14.dep_00604B34(I2).F10;
PA4(S4)^[I2] := F14.dep_00604B34(I2).F14;
PA4(S8)^[I2] := F14.dep_00604B34(I2).F2C;
PA4(SC)^[I2] := F14.dep_00604B34(I2).F30;
PA4(S10)^[I2] := F14.dep_00604B34(I2).F34;
PA4(S14)^[I2] := F14.dep_00604B34(I2).F1C;
PA4(S18)^[I2] := F14.dep_00604B34(I2).F20;
PA4(S1C)^[I2] := F14.dep_00604B34(I2).F24;
end;
  dep_00412B18(F3C);
  dep_00412B18(F40);
  dep_00412B18(F44);
  F3C := dep_004AF4A4.dep_004AF938(L0, S0, S4, 0, F14.dep_00425DDC);
  F40 := dep_004AF4A4.dep_004AF938(S8, SC, S10, 0, F14.dep_00425DDC);
  F44 := dep_004AF4A4.dep_004AF938(S14, S18, S1C, 0, F14.dep_00425DDC);
  dep_00402EAC(L0);
  dep_00402EAC(S0);
  dep_00402EAC(S4);
  dep_00402EAC(S8);
  dep_00402EAC(SC);
  dep_00402EAC(S10);
  dep_00402EAC(S14);
  dep_00402EAC(S18);
  dep_00402EAC(S1C);
  dep_00412B18(F30);
  L3 := TW00605438_12(dep_006040E8.dep_006047A8(0));
  F30 := TD006047A8(L3);
  L3.V2(F14.dep_00604B34(0));
  F58 := -1;
end;
end.
