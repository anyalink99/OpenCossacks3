unit GB004A825C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TPl = record A, B, C, D: Single; end;
TC4 = record P0, P1, P2, P3: TVec3; end;
TFr = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TPl;
  F38: TPl;
  F48: TPl;
  F58: TPl;
  F68: TPl;
  F78: TPl;
end;
procedure dep_004A7890(const A, B, C: TPl; var V: TVec3);
function dep_004A582C(const Pl: TPl; const P: TVec3): Single;
function dep_004A8078(const P: TVec3; const A, B: TC4): Single;
function sub_004A825C(const P: TVec3; F: TFr; R: Single): Boolean;
implementation
procedure dep_004A7890(const A, B, C: TPl; var V: TVec3); begin end;
function dep_004A582C(const Pl: TPl; const P: TVec3): Single; begin Result := 0; end;
function dep_004A8078(const P: TVec3; const A, B: TC4): Single; begin Result := 0; end;
function sub_004A825C(const P: TVec3; F: TFr; R: Single): Boolean;
var D1, D2, D3, D4, D6, D5, NegR: Single; C1: TC4; C2: TC4; B: Boolean; N: Integer;
begin
  NegR := -R;
  dep_004A7890(F.F68, F.F58, F.F28, C1.P0);
  dep_004A7890(F.F68, F.F38, F.F28, C1.P1);
  dep_004A7890(F.F68, F.F38, F.F48, C1.P2);
  dep_004A7890(F.F68, F.F58, F.F48, C1.P3);
  dep_004A7890(F.F78, F.F58, F.F28, C2.P0);
  dep_004A7890(F.F78, F.F38, F.F28, C2.P1);
  dep_004A7890(F.F78, F.F38, F.F48, C2.P2);
  dep_004A7890(F.F78, F.F58, F.F48, C2.P3);
  D1 := dep_004A582C(F.F28, P);
  D2 := dep_004A582C(F.F48, P);
  D3 := dep_004A582C(F.F38, P);
  D4 := dep_004A582C(F.F58, P);
  D5 := dep_004A582C(F.F68, P);
  D6 := dep_004A582C(F.F78, P);
  B := (D1 > NegR) and (D2 > NegR) and (D3 > NegR) and (D4 > NegR) and (D5 > NegR) and (D6 > NegR);
  if not B then
  begin
    Result := False;
    Exit;
  end;
  N := Integer(D1 < 0) + Integer(D2 < 0) + Integer(D3 < 0) + Integer(D4 < 0) + Integer(D5 < 0) + Integer(D6 < 0);
  if N > 1 then
    if dep_004A8078(P, C1, C2) > R then
      B := False;
  Result := B;
end;
end.
