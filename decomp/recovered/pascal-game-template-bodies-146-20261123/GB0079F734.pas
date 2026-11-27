unit GB0079F734;
//sym TX.slot1
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TQ = class(TObject)
  F4: Integer;
  F8: Boolean;
end;
TX = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: TVec3;
  Pad2: array[0..$28-$1C-1] of Byte;
  F28: TVec3;
  F34: TQ;
  F38: Integer;
  F3C: Single;
  F40: Integer;
  F44: Single;
  procedure dep_0079E0BC;
  function dep_0079DD60: Boolean;
  procedure dep_0079F564(const D: TVec3);
  procedure dep_0079F668(const A, D: TVec3; S: Single);
  function dep_0079BDC0(N: Integer): Integer;
  procedure dep_0079C340(const A, D: TVec3; N: Integer; S: Single);
  procedure dep_0079BFA4(const A, D: TVec3; N: Integer; var P, Q: TVec3);
  procedure dep_0079C6B8(var P, Q, D: TVec3; N: Integer);
  procedure dep_0079DCC4;
  procedure slot1;
end;
function dep_004A3910(const A, B: TVec3): Single;
procedure dep_004A3A84(V: PVec3; P: Pointer; A: Single);
var dep_008FC6BC: Pointer;
implementation
procedure TX.dep_0079E0BC; begin end;
function TX.dep_0079DD60: Boolean; begin Result := False; end;
procedure TX.dep_0079F564(const D: TVec3); begin end;
procedure TX.dep_0079F668(const A, D: TVec3; S: Single); begin end;
function TX.dep_0079BDC0(N: Integer): Integer; begin Result := 0; end;
procedure TX.dep_0079C340(const A, D: TVec3; N: Integer; S: Single); begin end;
procedure TX.dep_0079BFA4(const A, D: TVec3; N: Integer; var P, Q: TVec3); begin end;
procedure TX.dep_0079C6B8(var P, Q, D: TVec3; N: Integer); begin end;
procedure TX.dep_0079DCC4; begin end;
procedure dep_004A3A84(V: PVec3; P: Pointer; A: Single); begin end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
procedure TX.slot1;
var
  D: TVec3;
  A1, A2, B1, B2: TVec3;
begin
  dep_0079E0BC;
  if not dep_0079DD60 then begin
    D := F10;
    dep_004A3A84(@D, Pointer(Integer(dep_008FC6BC) * 1), -1.5707963705);
    dep_0079F564(D);
    F34.F8 := True;
    dep_0079F668(F28, D, F44);
    if dep_0079BDC0(0) + dep_0079BDC0(2) = 0 then
      dep_0079C340(F28, D, 1, F3C)
    else begin
      dep_0079BFA4(F28, D, 0, A1, A2);
      dep_0079BFA4(F28, D, 2, B1, B2);
      if dep_004A3910(F28, A1) < dep_004A3910(F28, B1) then A1 := B1;
      if dep_004A3910(F28, A2) < dep_004A3910(F28, B2) then A2 := B2;
      dep_0079C6B8(A1, A2, D, 1);
    end;
    dep_0079DCC4;
  end;
end;
end.
