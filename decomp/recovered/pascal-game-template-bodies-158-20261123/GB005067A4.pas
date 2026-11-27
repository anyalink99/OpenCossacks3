unit GB005067A4;
interface
{$R-}
type
TV3 = record X, Y, Z: Single; end;
TV4 = record X, Y, Z, W: Single; end;
TV3Arr = array[0..$FFFFF] of TV3; PV3Arr = ^TV3Arr;
TV4Arr = array[0..$FFFFF] of TV4; PV4Arr = ^TV4Arr;
TIArr = array[0..$FFFFF] of Integer; PIArr = ^TIArr;
TA = class Pad0: array[0..3] of Byte; F8: Integer; Pad1: array[0..$17] of Byte; F24: PV3Arr;
  procedure V0; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V8(S: TObject); virtual; abstract;
  constructor dep_004A9B84;
  procedure dep_004A95B4(N: Integer); end;
TB = class Pad0: array[0..3] of Byte; F8: Integer; Pad1: array[0..$17] of Byte; F24: PV4Arr;
  procedure V0; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V8(S: TObject); virtual; abstract;
  constructor dep_004AA0E0;
  procedure dep_004A95B4(N: Integer); end;
TAC = class of TA;
TBC = class of TB;
TI = class Pad0: array[0..3] of Byte; F8: Integer; Pad1: array[0..$17] of Byte; F24: PIArr; end;
TItem = class Pad0: array[0..7] of Byte; FC: TA; F10: TA; end;
TL60 = class Pad0: array[0..7] of Byte; FC: Integer;
  function dep_004FB73C(K: Integer): TItem; end;
TM = class Pad0: array[0..7] of Byte; FC: TA; F10: TA; Pad1: array[0..$1F] of Byte; F34: TA; Pad2: array[0..3] of Byte; F3C: TB;
  Pad3: array[0..$F] of Byte; F50: Integer; F54: Integer; Pad4: array[0..3] of Byte; F5C: Boolean; Pad5: array[0..2] of Byte; F60: TL60;
  function dep_004F93D8: TA;
  function dep_004F93F0: TA; end;
TM2 = class(TM) end;
TMC = class of TM2;
TS8 = class Pad0: array[0..$17] of Byte; F1C: TM; end;
TS = class Pad0: array[0..3] of Byte; F8: TS8; Pad1: array[0..$F] of Byte; F1C: TI;
  procedure sub_005067A4; end;
var dep_004A89AC: TAC;
  dep_004A8AAC: TBC;
  dep_004F6368: TMC;
implementation
constructor TA.dep_004A9B84; begin end;
procedure TA.dep_004A95B4(N: Integer); begin end;
constructor TB.dep_004AA0E0; begin end;
procedure TB.dep_004A95B4(N: Integer); begin end;
function TL60.dep_004FB73C(K: Integer): TItem; begin Result := nil; end;
function TM.dep_004F93D8: TA; begin Result := nil; end;
function TM.dep_004F93F0: TA; begin Result := nil; end;
procedure TS.sub_005067A4;
var
  M: TM;
  K: Integer;
  P8: PIArr;
  PC, P10, P14: PV3Arr;
  P18: PV4Arr;
  P1C, P20: PV3Arr;
  B24, B25, B26, B27, B28: Boolean;
  L2C, L30, L34: TA;
  L38, L3C: TA;
  L40: TB;
  I, J: Integer;
begin
  M := F8.F1C;
  P8 := F1C.F24;
  PC := M.FC.F24;
  P10 := M.F10.F24;
  P14 := M.F34.F24;
  P18 := M.F3C.F24;
  if M.F5C then
  begin
    if (M.F50 > -1) and (M.F50 * 1 < M.F34.F8) then
    begin
      P1C := M.dep_004F93D8.F24;
      B27 := M.dep_004F93D8.F8 = M.FC.F8;
    end
    else
    begin
      P1C := nil;
      B27 := False;
    end;
    if (M.F54 > -1) and (M.F54 < M.F34.F8) then
    begin
      P20 := M.dep_004F93F0.F24;
      B28 := M.dep_004F93F0.F8 = M.FC.F8;
    end
    else
    begin
      P20 := nil;
      B28 := False;
    end;
  end
  else
  begin
    P1C := nil;
    B27 := False;
    P20 := nil;
    B28 := False;
  end;
  B24 := M.FC.F8 = M.F10.F8;
  B25 := TA(Pointer(Integer(M.FC) * 1)).F8 = M.F34.F8;
  B26 := TA(Pointer(1 * Integer(M.FC))).F8 = M.F3C.F8;
  L2C := dep_004A89AC.dep_004A9B84;
  L30 := dep_004A89AC.dep_004A9B84;
  L34 := dep_004A89AC.dep_004A9B84;
  L40 := dep_004A8AAC.dep_004AA0E0;
  L38 := dep_004A89AC.dep_004A9B84;
  L3C := dep_004A89AC.dep_004A9B84;
  L2C.dep_004A95B4(F1C.F8);
  if B24 then L30.dep_004A95B4(F1C.F8);
  if B25 then L34.dep_004A95B4(F1C.F8);
  if B26 then L40.dep_004A95B4(F1C.F8);
  if B27 then L38.dep_004A95B4(F1C.F8);
  if B28 then L3C.dep_004A95B4(F1C.F8);
  if M is dep_004F6368 then
  begin
    for I := 0 to F1C.F8 - 1 do
    begin
      J := P8^[I];
      if M.FC.F8 > 0 then L2C.F24^[I] := PC^[J];
      if B24 and (M.F10.F8 > 0) then L30.F24^[I] := P10^[J];
      if B25 then L34.F24^[I] := P14^[J];
      if B26 then L40.F24^[I] := P18^[J];
      if B27 then L38.F24^[I] := P1C^[J];
      if B28 then L3C.F24^[I] := P20^[J];
    end;
    M.FC.V8(L2C);
    M.F10.V8(L30);
    M.F34.V8(L34);
    M.F3C.V8(L40);
    if B27 then M.dep_004F93D8.V8(L38);
    if B28 then M.dep_004F93F0.V8(L3C);
    for K := 0 to M.F60.FC - 1 do
    begin
      with TM(Pointer(Integer(M) * 1)) do
      begin
        PC := F60.dep_004FB73C(K).FC.F24;
        P10 := F60.dep_004FB73C(K).F10.F24;
      end;
      for I := 0 to F1C.F8 - 1 do
      begin
        J := P8^[I];
        L2C.F24^[I] := PC^[J];
        L30.F24^[I] := P10^[J];
      end;
      with TM(Pointer(Integer(M) * 1)) do
      begin
        F60.dep_004FB73C(K).FC.V8(L2C);
        F60.dep_004FB73C(K).F10.V8(L30);
      end;
    end;
    for I := 0 to F1C.F8 - 1 do
      P8^[I] := I;
  end
  else
  begin
    for I := 0 to F1C.F8 - 1 do
    begin
      J := P8^[I];
      L2C.F24^[I] := PC^[J];
      if B24 then L30.F24^[I] := P10^[J];
      if B25 then L34.F24^[I] := P14^[J];
      if B26 then L40.F24^[I] := P18^[J];
      if B27 then L38.F24^[I] := P1C^[J];
      if B28 then L3C.F24^[I] := P20^[J];
      P8^[I] := I;
    end;
    M.FC.V8(L2C);
    M.F10.V8(L30);
    M.F34.V8(L34);
    M.F3C.V8(L40);
    if B27 then M.dep_004F93D8.V8(L38);
    if B28 then M.dep_004F93F0.V8(L3C);
  end;
  L2C.Free;
  L30.Free;
  L34.Free;
  L40.Free;
  L38.Free;
  L3C.Free;
end;
end.
