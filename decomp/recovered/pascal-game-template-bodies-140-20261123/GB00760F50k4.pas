unit GB00760F50k4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TEv = procedure(A: Integer; X, Z: Single) of object;
TOb = class(TObject)
  procedure dep_004CA538(const R: TVec3; var V: TVec3);
end;
TB = class(TObject)
  F4: TOb;
end;
TP1 = class(TObject)
  F4: TB;
end;
TP2 = class(TObject)
  F4: TVec3;
end;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TEv;
  procedure sub_00760F50(P1: TP1; P2: TP2; A: Integer);
end;
implementation
procedure TOb.dep_004CA538(const R: TVec3; var V: TVec3); begin end;
procedure TX.sub_00760F50(P1: TP1; P2: TP2; A: Integer);
var PA: Pointer absolute P2; V: TVec3; R: TOb;
begin
  if Assigned(F48) then begin
    R := P1.F4.F4;
    repeat R.dep_004CA538(P2.F4, V); Self := Self; until True;
    F48(A, V.X, V.Z);
  end;
end;
end.
