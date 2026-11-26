unit GB007E59F0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec3Arr = array[0..100000] of TVec3;
PVec3Arr = ^TVec3Arr;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad: array[$C..$23] of Byte;
  F24: PVec3Arr;
  procedure dep_004A96E8(I: Integer);
end;
TX = class(TObject)
  procedure sub_007E59F0(P1: Pointer; P2: TL);
end;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A3910(const A, B: TVec3): Single;
function dep_004A3950(const A, B: TVec3): Single;
procedure dep_007B5434(P: Pointer; const A, D: TVec3; Dist, Eps: Single; var T: TVec3);
implementation
procedure TL.dep_004A96E8(I: Integer); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A3950(const A, B: TVec3): Single; begin Result := 0; end;
procedure dep_007B5434(P: Pointer; const A, D: TVec3; Dist, Eps: Single; var T: TVec3); begin end;
procedure TX.sub_007E59F0(P1: Pointer; P2: TL);
var Eps: Single; T, D: TVec3; I, J: Integer;
begin
  I := 0;
  Eps := 0.001;
  while I < P2.F8 - 1 do begin
    J := I + 2;
    while J < P2.F8 do begin
      D := dep_004A2504(P2.F24^[J], P2.F24^[I]);
      dep_007B5434(P1, P2.F24^[I], D, dep_004A3910(P2.F24^[I], P2.F24^[J]), Eps, T);
      if dep_004A3950(T, P2.F24^[J]) >= Eps then Break;
      P2.dep_004A96E8(J - 1);
    end;
    Inc(I);
  end;
end;
end.
