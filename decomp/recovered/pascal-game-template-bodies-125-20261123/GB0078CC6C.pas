unit GB0078CC6C;
{$G+}
interface
uses GC0078CC6C;
type
TQuad = array[0..3] of TVec3;
TB = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TQuad;
  Pad1: array[0..$90-$3C-1] of Byte;
  F90: TVec3;
end;
TA = class;
T8 = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TA;
  F6C: TA;
end;
TA = class(TObject)
  F4: Integer;
  F8: T8;
  Pad0: array[0..$68-13] of Byte;
  F68: TA;
  F6C: TA;
  procedure sub_0078CC6C(P2, P3: Integer; var Dist: Single; var Out: TVec3);
end;
function dep_0078A03C(A: TA; B: Integer): TB;
procedure dep_0078B8A8(A: TA; B: Integer; C: Boolean);
function dep_00789CDC(O: TB): TVec3;
function dep_0050EF78(const A, B, C, D: TVec3; X, Z: Single): Integer;
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_0050FD4C(const A, B: TVec3): Boolean;
procedure dep_004A328C(var V: TVec3);
function dep_00510220(const T: TQuad; const P: TVec3): Boolean;
function dep_0050DFF8(var X, Z: Single; AX, AZ, BX, BZ, PX, PZ, QX, QZ: Single): Boolean;
implementation
function dep_0078A03C(A: TA; B: Integer): TB; begin Result := nil; end;
procedure dep_0078B8A8(A: TA; B: Integer; C: Boolean); begin end;
function dep_00789CDC(O: TB): TVec3; begin end;
function dep_0050EF78(const A, B, C, D: TVec3; X, Z: Single): Integer; begin Result := 0; end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_0050FD4C(const A, B: TVec3): Boolean; begin Result := False; end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_00510220(const T: TQuad; const P: TVec3): Boolean; begin Result := False; end;
function dep_0050DFF8(var X, Z: Single; AX, AZ, BX, BZ, PX, PZ, QX, QZ: Single): Boolean; begin Result := False; end;
procedure TA.sub_0078CC6C(P2, P3: Integer; var Dist: Single; var Out: TVec3);
var Tri: TQuad; P, Q, A, B, R: TVec3; O1, O2: TB; I: Integer;
begin
  O1 := dep_0078A03C(Self, P2);
  O2 := dep_0078A03C(F8.F6C, P3);
  if (O1 = nil) or (O2 = nil) then Exit;
  dep_0078B8A8(Self, P2, False);
  dep_0078B8A8(F8.F6C, P3, False);
  Tri := O2.FC;
  P := O1.F90;
  Q := dep_00789CDC(O2);
  P.Y := 0;
  Q.Y := 0;
  if dep_0050EF78(Tri[0], Tri[1], Tri[2], Tri[3], P.X, P.Z) = 1 then
  begin
    Out := dep_008F4A68;
    Dist := 0;
    Exit;
  end;
  R.Y := 0;
  Dist := dep_005103E0(P, Q);
  Out := dep_004A2504(Q, P);
  if dep_0050FD4C(Out, dep_008F4A98) then
    Out := dep_008F4A68
  else
    dep_004A328C(Out);
  if dep_00510220(Tri, O1.FC[0]) then
  begin
    Dist := 0;
    Exit;
  end;
  for I := 0 to 3 do
  begin
    A := Tri[I];
    B := Tri[(I + 1) mod 4];
    if dep_0050DFF8(R.X, R.Z, A.X, A.Z, B.X, B.Z, P.X, P.Z, Q.X, Q.Z) then
    begin
      Dist := dep_005103E0(P, R);
      Exit;
    end;
  end;
end;
end.
