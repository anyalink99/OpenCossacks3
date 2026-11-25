unit GB00509EA4;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TVec3 = record X, Y, Z: Single; end;
TVec3Arr = array[0..0] of TVec3;
PVec3Arr = ^TVec3Arr;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$17] of Byte;
  F24: PVec3Arr;
end;
TM = class(TObject)
  function dep_004FB3F0(A, B: Integer): TL;
end;
TV = class(TObject)
  Pad0: array[0..$A3] of Byte;
  FA8: Byte;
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
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36; virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39; virtual;
  procedure V40; virtual;
  procedure V41; virtual;
  procedure V42; virtual;
  procedure V43; virtual;
  procedure V44; virtual;
  procedure V45; virtual;
  procedure V46; virtual;
  function V47: TM; virtual;
  procedure dep_004CA4D8(const A: TVec4; out M: TVec4);
  procedure dep_004CA518(const A: TVec4; out M: TVec4);
  function sub_00509EA4(const A, B: TVec4; P1, P2: PVec4): Boolean;
end;
procedure dep_004A229C(var D: TVec4; const S: TVec4);
function dep_004A758C(const A, B: TVec4; const C, D, E: TVec3; out V1, V2: TVec4): Boolean;
function dep_004A396C(const A, B: TVec4): Single;
procedure dep_004A35B4(var V: TVec4);
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.V14; begin end;
procedure TV.V15; begin end;
procedure TV.V16; begin end;
procedure TV.V17; begin end;
procedure TV.V18; begin end;
procedure TV.V19; begin end;
procedure TV.V20; begin end;
procedure TV.V21; begin end;
procedure TV.V22; begin end;
procedure TV.V23; begin end;
procedure TV.V24; begin end;
procedure TV.V25; begin end;
procedure TV.V26; begin end;
procedure TV.V27; begin end;
procedure TV.V28; begin end;
procedure TV.V29; begin end;
procedure TV.V30; begin end;
procedure TV.V31; begin end;
procedure TV.V32; begin end;
procedure TV.V33; begin end;
procedure TV.V34; begin end;
procedure TV.V35; begin end;
procedure TV.V36; begin end;
procedure TV.V37; begin end;
procedure TV.V38; begin end;
procedure TV.V39; begin end;
procedure TV.V40; begin end;
procedure TV.V41; begin end;
procedure TV.V42; begin end;
procedure TV.V43; begin end;
procedure TV.V44; begin end;
procedure TV.V45; begin end;
procedure TV.V46; begin end;
function TV.V47: TM; begin Result := nil; end;
procedure TV.dep_004CA4D8(const A: TVec4; out M: TVec4); begin end;
procedure TV.dep_004CA518(const A: TVec4; out M: TVec4); begin end;
function TM.dep_004FB3F0(A, B: Integer): TL; begin Result := nil; end;
procedure dep_004A229C(var D: TVec4; const S: TVec4); begin end;
function dep_004A758C(const A, B: TVec4; const C, D, E: TVec3; out V1, V2: TVec4): Boolean; begin Result := False; end;
function dep_004A396C(const A, B: TVec4): Single; begin Result := 0; end;
procedure dep_004A35B4(var V: TVec4); begin end;
function TV.sub_00509EA4(const A, B: TVec4; P1, P2: PVec4): Boolean;
var L: TL; D: Single; Best: Single; A2: TVec4; B2: TVec4; V1: TVec4; V2: TVec4; M: TVec4; I: Integer;
begin
  L := V47.dep_004FB3F0(0, 0);
  try
    dep_004CA4D8(A, M);
    dep_004A229C(A2, M);
    dep_004CA4D8(B, M);
    dep_004A229C(B2, M);
    Best := -1;
    I := 0;
    while I < L.F8 do
    begin
      if dep_004A758C(A2, B2, L.F24^[I], L.F24^[I + 1], L.F24^[I + 2], V1, V2) then
      begin
        D := dep_004A396C(A2, V1);
        if (D < Best) or (Best < 0) then
        begin
          Best := D;
          if P1 <> nil then P1^ := V1;
          if P2 <> nil then P2^ := V2;
        end;
      end;
      Inc(I, 3);
    end;
  finally
    L.Free;
  end;
  Result := Best >= 0;
  if Result then
  begin
    if P1 <> nil then
    begin
      dep_004CA518(P1^, M);
      dep_004A229C(P1^, M);
    end;
    if P2 <> nil then
    begin
      dep_004CA518(P2^, M);
      dep_004A229C(P2^, M);
      if FA8 = 1 then
        dep_004A35B4(P2^);
    end;
  end;
end;
end.
