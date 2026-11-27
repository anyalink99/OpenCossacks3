unit GB0081197C;
interface
type
TVec3 = record X, Y, Z: Single; end;
T44 = record A: array[0..3] of Integer; end;
TEv = procedure(var H: Single; var R: T44; X, Z: Single; var L: Single) of object;
TC8 = class(TObject)
  function dep_0082EDCC(X, Z: Integer): Single;
end;
TCC = class(TObject)
  Pad0: array[0..$B8-5] of Byte;
  FB8: TEv;
  function dep_0081348C(X, Z: Integer): Boolean;
end;
TS = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TC8;
  FCC: TCC;
  Pad1: array[0..$D4-$D0-1] of Byte;
  FD4, FD8: Integer;
  procedure dep_008114B8(const P1: TVec3; var P2: TVec3; var A1, A2: TVec3);
  procedure sub_0081197C(const P1: TVec3; var P2: TVec3; var A1, A2: TVec3);
end;
function dep_004A6AA0(S: Single): Integer;
procedure dep_004A2188(var R: TVec3; X, Y, Z: Single);
implementation
function TC8.dep_0082EDCC(X, Z: Integer): Single; begin Result := 0; end;
function TCC.dep_0081348C(X, Z: Integer): Boolean; begin Result := False; end;
procedure TS.dep_008114B8(const P1: TVec3; var P2: TVec3; var A1, A2: TVec3); begin end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
procedure dep_004A2188(var R: TVec3; X, Y, Z: Single); begin end;
procedure TS.sub_0081197C(const P1: TVec3; var P2: TVec3; var A1, A2: TVec3);
var PX, PZ, L10, L14, H1, H2, H3, H4: Single; IX, IZ, GX, GZ: Integer; L44: T44;
  B: Boolean; K1, K2: Integer;
begin
  PX := P1.X;
  PZ := P1.Z;
  L10 := P1.Y;
  if (-FD4 * 0.5 > PX) or (FD4 * 0.5 < PX) or (-FD8 * 0.5 > PZ) or (FD8 * 0.5 < PZ) then begin
    dep_008114B8(P1, P2, A1, A2);
    Exit;
  end;
  IX := dep_004A6AA0(PX);
  IZ := dep_004A6AA0(PZ);
  GX := FD4 div 2 + IX;
  GZ := dep_004A6AA0(-PZ) + FD8 div 2;
  dep_004A2188(A1, IX + 1, FC8.dep_0082EDCC(GX + 1, GZ), IZ + 1);
  dep_004A2188(A2, IX, FC8.dep_0082EDCC(GX, GZ + 1), IZ);
  if PX - IX > PZ - IZ then begin
    P2 := A1;
    A1 := A2;
    A2 := P2;
    dep_004A2188(P2, IX + 1, FC8.dep_0082EDCC(GX + 1, GZ + 1), IZ);
  end else
    dep_004A2188(P2, IX, FC8.dep_0082EDCC(GX, GZ), IZ + 1);
  K1 := dep_004A6AA0(2 * PX + FD4);
  K2 := dep_004A6AA0(2 * PZ + FD8);
  B := FCC.dep_0081348C(K1, K2) or FCC.dep_0081348C(K1 - 2, K2) or FCC.dep_0081348C(K1 + 2, K2) or
    FCC.dep_0081348C(K1, K2 - 2) or FCC.dep_0081348C(K1, K2 + 2) or FCC.dep_0081348C(K1 - 2, K2 - 2) or
    FCC.dep_0081348C(K1 - 2, K2 + 2) or FCC.dep_0081348C(K1 + 2, K2 - 2) or FCC.dep_0081348C(K1 + 2, K2 + 2);
  if B then begin
    FCC.FB8(H1, L44, GX - FD4 div 2, GZ - FD8 div 2, L14);
    FCC.FB8(H2, L44, GX + 1 - FD4 div 2, GZ - FD8 div 2, L14);
    FCC.FB8(H3, L44, GX - FD4 div 2, GZ + 1 - FD8 div 2, L14);
    FCC.FB8(H4, L44, GX + 1 - FD4 div 2, GZ + 1 - FD8 div 2, L14);
    A1.Y := H2;
    A2.Y := H3;
    if PX - IX > PZ - IZ then P2.Y := H4 else P2.Y := H1;
  end;
end;
end.
