unit ClassicAttackFormation;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TE = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TVec3;
  Pad1: array[0..11] of Byte;
  F28: TVec3;
  F34: TE;
  Pad2: array[0..3] of Byte;
  F3C: Single;
  Pad3: array[0..3] of Byte;
  F44: Single;
  procedure dep_0079E0BC(E: TE);
  function dep_0079DD60: Boolean;
  procedure dep_0079C340(const P, D: TVec3; A: Integer; B: Single);
  procedure dep_0079BE44(const P, D: TVec3; A: Integer; var R: TVec3);
  function dep_0079BDC0(I: Integer): Integer;
  procedure dep_0079BFA4(const P, D: TVec3; Tag: Integer; var R1, R2: TVec3);
  procedure dep_0079C6B8(const Left, Right, Direction: TVec3; Tag: Integer);
  procedure dep_0079DCC4;
  procedure UpdateFormation(E: TE);
end;
var dep_008FC6BC: PVec3;
procedure dep_004A3A84(var V: TVec3; var Axis: TVec3; Angle: Single);
function dep_004A3910(const A, B: TVec3): Single;
implementation
procedure TX.dep_0079E0BC(E: TE); begin end;
function TX.dep_0079DD60: Boolean; begin Result := False; end;
procedure TX.dep_0079C340(const P, D: TVec3; A: Integer; B: Single); begin end;
procedure TX.dep_0079BE44(const P, D: TVec3; A: Integer; var R: TVec3); begin end;
function TX.dep_0079BDC0(I: Integer): Integer; begin Result := 0; end;
procedure TX.dep_0079BFA4(const P, D: TVec3; Tag: Integer; var R1, R2: TVec3); begin end;
procedure TX.dep_0079C6B8(const Left, Right, Direction: TVec3; Tag: Integer); begin end;
procedure TX.dep_0079DCC4; begin end;
procedure dep_004A3A84(var V: TVec3; var Axis: TVec3; Angle: Single); begin end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
procedure TX.UpdateFormation(E: TE);
var L00, L0C, L18, L24, L30, L3C, Q, Q2, Dir: TVec3;
begin
  dep_0079E0BC(E);
  if dep_0079DD60 then Exit;
  F34.F8 := True;
  Dir := F10;
  dep_004A3A84(Dir, dep_008FC6BC^, -1.5707963705);
  dep_0079C340(F28, Dir, 0, F44);
  dep_0079BE44(F28, Dir, 0, Q);
  dep_0079C340(Q, Dir, 2, F44);
  dep_0079BE44(Q, Dir, 2, Q2);
  dep_0079C340(Q2, Dir, 3, F44);
  if (dep_0079BDC0(0) = 0) and (dep_0079BDC0(2) = 0) then
    Q := Q2
  else if dep_0079BDC0(2) = 0 then
    Q := F28;
  if dep_0079BDC0(0) + dep_0079BDC0(2) + dep_0079BDC0(3) = 0 then
    dep_0079C340(F28, Dir, 1, F3C)
  else begin
    dep_0079BFA4(Q, Dir, 0, L00, L0C);
    dep_0079BFA4(Q, Dir, 2, L18, L24);
    dep_0079BFA4(Q, Dir, 3, L30, L3C);
    if dep_004A3910(Q, L00) < dep_004A3910(Q, L18) then L00 := L18;
    if dep_004A3910(Q, L00) < dep_004A3910(Q, L30) then L00 := L30;
    if dep_004A3910(Q, L0C) < dep_004A3910(Q, L24) then L0C := L24;
    if dep_004A3910(Q, L0C) < dep_004A3910(Q, L3C) then L0C := L3C;
    dep_0079C6B8(L00, L0C, Dir, 1);
  end;
  dep_0079DCC4;
  E.F8 := True;
end;
end.
