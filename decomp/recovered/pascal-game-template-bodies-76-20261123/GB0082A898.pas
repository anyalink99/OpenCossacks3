unit GB0082A898;
{$G+}
interface
uses GC0082A898;
type
TArr4 = array[0..3] of TVec3;
TPoly = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_004A9D98(I: Integer): TVec3;
end;
procedure sub_0082A898(Obj: TPoly; var Dest: TArr4);
procedure dep_004A21B4(var A: TVec3; const B: TVec3);
function dep_0050E4D0(F: Boolean; var A, B: Single; X1, Z1, X2, Z2, X3, Z3, X4, Z4: Single): Boolean;
implementation
function TPoly.dep_004A9D98(I: Integer): TVec3; begin end;
procedure dep_004A21B4(var A: TVec3; const B: TVec3); begin end;
function dep_0050E4D0(F: Boolean; var A, B: Single; X1, Z1, X2, Z2, X3, Z3, X4, Z4: Single): Boolean; begin end;
procedure sub_0082A898(Obj: TPoly; var Dest: TArr4);
var I, J, K: Byte; A, B: Single; L: Byte;
begin
  for L := 0 to 3 do dep_004A21B4(Dest[L], dep_008F4A98);
  if (Obj <> nil) and (Obj.F8 = 4) then
    for I := 0 to 3 do
      for J := 0 to 3 do
        for K := 0 to 3 do
          for L := 0 to 3 do
            if (I <> J) and (I <> K) and (I <> L) and (J <> K) and (J <> L) and (K <> L) then
              if dep_0050E4D0(True, A, B,
                Obj.dep_004A9D98(I).X, Obj.dep_004A9D98(I).Z,
                Obj.dep_004A9D98(K).X, Obj.dep_004A9D98(K).Z,
                Obj.dep_004A9D98(J).X, Obj.dep_004A9D98(J).Z,
                Obj.dep_004A9D98(L).X, Obj.dep_004A9D98(L).Z) then
              begin
                dep_004A21B4(Dest[0], Obj.dep_004A9D98(I));
                dep_004A21B4(Dest[1], Obj.dep_004A9D98(J));
                dep_004A21B4(Dest[2], Obj.dep_004A9D98(K));
                dep_004A21B4(Dest[3], Obj.dep_004A9D98(L));
                Exit;
              end;
end;
end.
