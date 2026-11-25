unit GB00561594;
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
TG = class(TObject)
  Pad0: array[0..$A3] of Byte;
  FA8: Byte;
  procedure dep_004CA4D8(const A: TVec4; out M: TVec4);
  procedure dep_004CA518(const A: TVec4; out M: TVec4);
end;
T60 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TM;
end;
TV = class(TObject)
  Pad0: array[0..$5B] of Byte;
  F60: T60;
  function dep_0056174C: TG;
  function sub_00561594(const A, B: TVec4; P1, P2: PVec4): Boolean;
end;
procedure dep_004A229C(var D: TVec4; const S: TVec4);
function dep_004A758C(const A, B: TVec4; const C, D, E: TVec3; out V1, V2: TVec4): Boolean;
function dep_004A396C(const A, B: TVec4): Single;
procedure dep_004A35B4(var V: TVec4);
implementation
procedure TG.dep_004CA4D8(const A: TVec4; out M: TVec4); begin end;
procedure TG.dep_004CA518(const A: TVec4; out M: TVec4); begin end;
function TM.dep_004FB3F0(A, B: Integer): TL; begin Result := nil; end;
procedure dep_004A229C(var D: TVec4; const S: TVec4); begin end;
function dep_004A758C(const A, B: TVec4; const C, D, E: TVec3; out V1, V2: TVec4): Boolean; begin Result := False; end;
function dep_004A396C(const A, B: TVec4): Single; begin Result := 0; end;
procedure dep_004A35B4(var V: TVec4); begin end;
function TV.dep_0056174C: TG; begin Result := nil; end;
function TV.sub_00561594(const A, B: TVec4; P1, P2: PVec4): Boolean;
var L: TL; D: Single; Best: Single; A2: TVec4; B2: TVec4; V1: TVec4; V2: TVec4; M: TVec4; I: Integer;
begin
  L := F60.F8.dep_004FB3F0(0, 0);
  try
    dep_0056174C.dep_004CA4D8(A, M);
    dep_004A229C(A2, M);
    dep_0056174C.dep_004CA4D8(B, M);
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
      dep_0056174C.dep_004CA518(P1^, M);
      dep_004A229C(P1^, M);
    end;
    if P2 <> nil then
    begin
      dep_0056174C.dep_004CA518(P2^, M);
      dep_004A229C(P2^, M);
      if dep_0056174C.FA8 = 1 then
        dep_004A35B4(P2^);
    end;
  end;
end;
end.
