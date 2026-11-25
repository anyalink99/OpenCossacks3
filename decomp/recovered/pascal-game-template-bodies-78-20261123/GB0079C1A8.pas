unit GB0079C1A8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TR = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TF = class(TObject)
  F4: TR;
  function dep_0084A958(X, Z: Integer): Boolean;
end;
TE = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: TVec3;
  Pad1: array[0..$10C-$F4-1] of Byte;
  F10C: TF;
  function dep_00791F04(I: Integer): Single;
  function dep_00791F28: Single;
end;
TX = class(TObject)
  function dep_0079B5B0(E: TE; const P, Q: TVec3; R: Single; var V: TVec3): Boolean;
  function sub_0079C1A8(E: TE; P: TVec3; Q: TVec3; U: Integer): Boolean;
end;
function dep_004A2188(X, Y, Z: Single): TVec3;
function dep_004A6AA0(V: Single): Integer;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
function dep_004A3910(const A, B: TVec3): Single;
implementation
function TF.dep_0084A958(X, Z: Integer): Boolean; begin Result := False; end;
function TE.dep_00791F04(I: Integer): Single; begin Result := 0; end;
function TE.dep_00791F28: Single; begin Result := 0; end;
function TX.dep_0079B5B0(E: TE; const P, Q: TVec3; R: Single; var V: TVec3): Boolean; begin Result := False; end;
function dep_004A2188(X, Y, Z: Single): TVec3; begin end;
function dep_004A6AA0(V: Single): Integer; begin Result := 0; end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function TX.sub_0079C1A8(E: TE; P: TVec3; Q: TVec3; U: Integer): Boolean;
var R8, D: Single; H, W: Integer; V34, V40: TVec3;
begin
  Self := Self; Self := Self; E := E; E := E; E := E;
  V34 := dep_004A2188(3.4E38, 3.4E38, 3.4E38);
  V40 := dep_004A2188(3.4E38, 3.4E38, 3.4E38);
  Result := False;
  with E.F10C.F4 do begin
    H := F4; H := H;
    W := F8;
  end;
  R8 := E.dep_00791F04(0);
  D := E.dep_00791F28;
  if E.F10C.dep_0084A958(dep_004A6AA0(2 * P.X) + H div 2, dep_004A6AA0(2 * P.Z) + W div 2) then begin
    E.FE8 := P;
    Result := True;
  end else if not dep_0079B5B0(E, P, Q, R8, V34) or
    not dep_0079B5B0(E, P, dep_004A368C(Q, -1), R8, V40) then begin
    if dep_004A3910(V40, P) < dep_004A3910(V34, P) then
      V34 := V40;
    E.FE8 := V34;
    Result := True;
  end;
end;
end.
