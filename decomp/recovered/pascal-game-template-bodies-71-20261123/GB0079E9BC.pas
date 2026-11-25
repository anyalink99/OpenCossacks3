unit GB0079E9BC;
{$G+}
interface
uses GC0079E9BC;
type
TW1 = class(TObject)
  F4: Integer;
  F8: Boolean;
end;
TV0079E9BC = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TVec3;
  Pad1: array[0..$28-$1C-1] of Byte;
  F28: TVec3;
  F34: TW1;
  Pad2: array[0..3] of Byte;
  F3C: Single;
  procedure dep_0079E0BC(A: TW1);
  function dep_0079DD60: Boolean;
  procedure dep_0079C340(const A, B: TVec3; N: Integer; X: Single);
  procedure dep_0079BE44(const A, B: TVec3; N: Integer; var R: TVec3);
  function dep_0079BDC0(P: Pointer): Integer;
  procedure dep_0079DCC4;
  procedure sub_0079E9BC(A: TW1);
end;
procedure dep_004A3A84(var V: TVec3; const Axis: TVec3; Angle: Single);
implementation
procedure TV0079E9BC.dep_0079E0BC(A: TW1); begin end;
function TV0079E9BC.dep_0079DD60: Boolean; begin Result := False; end;
procedure TV0079E9BC.dep_0079C340(const A, B: TVec3; N: Integer; X: Single); begin end;
procedure TV0079E9BC.dep_0079BE44(const A, B: TVec3; N: Integer; var R: TVec3); begin end;
function TV0079E9BC.dep_0079BDC0(P: Pointer): Integer; begin Result := 0; end;
procedure TV0079E9BC.dep_0079DCC4; begin end;
procedure dep_004A3A84(var V: TVec3; const Axis: TVec3; Angle: Single); begin end;
procedure TV0079E9BC.sub_0079E9BC(A: TW1);
var V, Dir, W: TVec3;
begin
  dep_0079E0BC(A);
  if not dep_0079DD60 then begin
    F34.F8 := True;
    Dir := F10;
    dep_004A3A84(Dir, dep_008F4A74, -Pi / 2);
    dep_0079C340(F28, Dir, 2, F3C);
    dep_0079BE44(F28, Dir, 2, V);
    dep_0079C340(V, Dir, 0, F3C);
    if dep_0079BDC0(nil) = 0 then dep_0079BE44(F28, Dir, 2, V);
    dep_0079BE44(V, Dir, 0, W);
    V := W;
    dep_0079C340(V, Dir, 1, F3C);
    dep_0079BE44(V, Dir, 1, W);
    V := W;
    dep_0079C340(V, Dir, 3, F3C);
    dep_0079DCC4;
    A.F8 := True;
  end;
end;
end.
