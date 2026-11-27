unit GB007456E4;
interface
uses GC007456E4;
type
TVec4 = record X, Y, Z, W: Single; end;
TItem = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC: string;
  F10: string;
  Pad1: array[$14..$17] of Byte;
  F18, F1C, F20: Single;
end;
TLst = class(TObject)
  Pad0: array[4..7] of Byte;
  F8: Integer;
  function dep_00424D50(I: Integer): TItem;
end;
TB = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC: TLst;
  F10: string;
end;
TA = class(TObject)
  Pad0: array[4..$4B] of Byte;
  F4C: string;
  F50: TB;
  procedure dep_00749A58;
end;
TA8 = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: Integer;
end;
TA8H = class(TObject)
  Pad0: array[4..7] of Byte;
  F8: TA8;
end;
TM = class(TObject)
  Pad0: array[4..$A7] of Byte;
  FA8: TA8H;
  function dep_007CCC18: Integer;
  function dep_007CCE00(I: Integer): TM;
  function dep_007C7DB8: string;
  procedure dep_007C5238(const S: string; X: Integer; A1, A2, A3, A4, A5, A6, A7: Integer);
  function dep_004CA428: TVec4;
  function dep_004CA3B8: TVec4;
  procedure dep_004CA444(const V: TVec4);
end;
TE = class(TObject)
  Pad0: array[4..$2F] of Byte;
  F30: Boolean;
end;
TD = class(TObject)
  function dep_00749DA0(const S: string): TE;
end;
TS = class(TObject)
  Pad0: array[4..$1B] of Byte;
  F1C: TD;
end;
TR48 = class(TObject)
  function dep_007492C4(I: Integer): TB;
end;
TQ = class(TObject)
  Pad0: array[4..$47] of Byte;
  F48: TR48;
end;
TF2C = class(TObject)
  function dep_0074A444(const S: string): TQ;
end;
TF34 = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC: string;
end;
TX = class(TObject)
  Pad0: array[4..$2B] of Byte;
  F2C: TF2C;
  Pad1: array[$30..$33] of Byte;
  F34: TF34;
  function dep_00745560(const S: string): Pointer;
  function dep_00745584(P: TA): TM;
  function dep_007455B0: TS;
  procedure sub_007456E4(var P1: TA; P2: TB);
end;
function dep_004A225C(X, Y, Z, W: Single): TVec4;
procedure dep_004A21A0(var V: TAff; const V4: TVec4);
function dep_004A2A60(const A, B: TAff): TAff;
function dep_004A3528(const A, B: TAff): Single;
function dep_004A6AF8(S: Single): Integer;
function dep_004A31FC(const A: TAff): Single;
function dep_0050DBF0(A, B: Single): Single;
procedure dep_004A3AC4(var V: TVec4; const Axis: TAff; Angle: Single);
procedure dep_004A2430(var V: TVec4; const D: TVec4);
implementation
function TLst.dep_00424D50(I: Integer): TItem; begin Result := nil; end;
procedure TA.dep_00749A58; begin end;
function TM.dep_007CCC18: Integer; begin Result := 0; end;
function TM.dep_007CCE00(I: Integer): TM; begin Result := nil; end;
function TM.dep_007C7DB8: string; begin end;
procedure TM.dep_007C5238(const S: string; X: Integer; A1, A2, A3, A4, A5, A6, A7: Integer); begin end;
function TM.dep_004CA428: TVec4; begin end;
function TM.dep_004CA3B8: TVec4; begin end;
procedure TM.dep_004CA444(const V: TVec4); begin end;
function TD.dep_00749DA0(const S: string): TE; begin Result := nil; end;
function TR48.dep_007492C4(I: Integer): TB; begin Result := nil; end;
function TF2C.dep_0074A444(const S: string): TQ; begin Result := nil; end;
function TX.dep_00745560(const S: string): Pointer; begin Result := nil; end;
function TX.dep_00745584(P: TA): TM; begin Result := nil; end;
function TX.dep_007455B0: TS; begin Result := nil; end;
function dep_004A225C(X, Y, Z, W: Single): TVec4; begin end;
procedure dep_004A21A0(var V: TAff; const V4: TVec4); begin end;
function dep_004A2A60(const A, B: TAff): TAff; begin end;
function dep_004A3528(const A, B: TAff): Single; begin Result := 0; end;
function dep_004A6AF8(S: Single): Integer; begin Result := 0; end;
function dep_004A31FC(const A: TAff): Single; begin Result := 0; end;
function dep_0050DBF0(A, B: Single): Single; begin Result := 0; end;
procedure dep_004A3AC4(var V: TVec4; const Axis: TAff; Angle: Single); begin end;
procedure dep_004A2430(var V: TVec4; const D: TVec4); begin end;
procedure TX.sub_007456E4(var P1: TA; P2: TB);
var
  L10: TItem;
  S14, S18: Single;
  S1, S2: string;
  L24: TM;
  L28: TB;
  V40, V50: TVec4;
  V5C, V68: TAff;
  M: TM;
  I, K: Integer;
  R: TE;
begin
  if (P1 = nil) or (P2 = nil) then Exit;
  if dep_00745560(F34.FC) = nil then Exit;
  P1.dep_00749A58;
  M := dep_00745584(P1);
  if M = nil then Exit;
  for I := M.dep_007CCC18 - 1 downto 0 do
  begin
    R := dep_007455B0.F1C.dep_00749DA0(M.dep_007CCE00(I).dep_007C7DB8);
    if (R = nil) or R.F30 then
      M.dep_007CCE00(I).Destroy;
  end;
  for I := 0 to P2.FC.F8 - 1 do
  begin
    if P2.FC.dep_00424D50(I) <> nil then
    begin
      S1 := P2.FC.dep_00424D50(I).FC;
      S2 := P2.FC.dep_00424D50(I).F10;
      M.dep_007C5238(S2, M.FA8.F8.F10, 0, 0, 0, 0, 0, 0, 0);
      V40 := M.dep_007CCE00(M.dep_007CCC18 - 1).dep_004CA428;
      L10 := P2.FC.dep_00424D50(I);
      V50 := dep_004A225C(L10.F18, L10.F1C, L10.F20, 0);
      dep_004A21A0(V5C, M.dep_004CA3B8);
      V68 := dep_004A2A60(dep_008F4A68, V5C);
      S14 := dep_004A3528(dep_008F4A68, V5C);
      S18 := dep_004A6AF8(V68.Y) * (dep_004A31FC(V68) / dep_004A31FC(V5C));
      dep_004A3AC4(V50, dep_008F4AB4, -dep_0050DBF0(S18, S14));
      dep_004A2430(V40, V50);
      M.dep_007CCE00(M.dep_007CCC18 - 1).dep_004CA444(V40);
      if F2C.dep_0074A444(L10.FC) <> nil then
      begin
        L24 := M.dep_007CCE00(M.dep_007CCC18 - 1);
        for K := L24.dep_007CCC18 - 1 downto 0 do
        begin
          R := dep_007455B0.F1C.dep_00749DA0(L24.dep_007CCE00(K).dep_007C7DB8);
          if (R = nil) or R.F30 then
            L24.dep_007CCE00(K).Destroy;
        end;
        L28 := F2C.dep_0074A444(L10.FC).F48.dep_007492C4(0);
        for K := 0 to L28.FC.F8 - 1 do
          L24.dep_007C5238(L28.FC.dep_00424D50(K).F10, M.FA8.F8.F10, 0, 0, 0, 0, 0, 0, 0);
      end;
    end;
  end;
  P1.F4C := P2.F10;
  P1.F50 := P2;
end;
end.
