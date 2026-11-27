unit GB005650AC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TSet8 = set of 0..7;
TO8 = class(TObject)
  procedure dep_004FB3C4(const V: TVec3);
end;
TO60 = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: TO8;
end;
TE = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TO60;
  function dep_005610F8: TVec3;
  procedure dep_00560F50(var A, B: TVec3);
end;
TG = class(TObject)
  function dep_0056233C(J: Integer): TE;
  function dep_00562434: Integer;
end;
TL = class(TObject)
  function dep_0089DF30(I: Integer): TG;
end;
TX = class(TObject)
  Pad0: array[0..$C7-5] of Byte;
  FC7: TSet8;
  Pad1: array[0..$158-$C8-1] of Byte;
  F158: TL;
  function dep_0056554C: Integer;
  procedure sub_005650AC;
end;
procedure dep_004A3564(const A: TVec3; var B: TVec3);
implementation
procedure TO8.dep_004FB3C4(const V: TVec3); begin end;
function TE.dep_005610F8: TVec3; begin end;
procedure TE.dep_00560F50(var A, B: TVec3); begin end;
function TG.dep_0056233C(J: Integer): TE; begin Result := nil; end;
function TG.dep_00562434: Integer; begin Result := 0; end;
function TL.dep_0089DF30(I: Integer): TG; begin Result := nil; end;
function TX.dep_0056554C: Integer; begin Result := 0; end;
procedure dep_004A3564(const A: TVec3; var B: TVec3); begin end;
procedure TX.sub_005650AC;
var I, J: Integer; V, A, B: TVec3;
begin
  if FC7 <> [] then
    for I := 0 to dep_0056554C - 1 do
      for J := 0 to F158.dep_0089DF30(I).dep_00562434 - 1 do
      begin
        if 3 in FC7 then
          dep_004A3564(F158.dep_0089DF30(I).dep_0056233C(J).dep_005610F8, V)
        else begin
          F158.dep_0089DF30(I).dep_0056233C(J).dep_00560F50(A, B);
          if 0 in FC7 then V.X := (A.X + B.X) * -0.5 else V.X := 0;
          if 1 in FC7 then V.Y := (A.Y + B.Y) * -0.5 else V.Y := 0;
          if 2 in FC7 then V.Z := (A.Z + B.Z) * -0.5 else V.Z := 0;
        end;
        F158.dep_0089DF30(I).dep_0056233C(J).F60.F8.dep_004FB3C4(V);
      end;
end;
end.
