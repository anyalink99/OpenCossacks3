unit GB00663B0C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TO1 = class(TObject)
  Pad: array[0..$54-4-1] of Byte;
  F54: TVec3;
  procedure dep_007B3C28;
  procedure dep_007B4520(const V: TVec3; var P: TVec3; A, B: Single);
end;
TG = class(TObject)
  function dep_007060D8(A: Integer): TO1;
end;
function dep_00705944: TG;
function dep_004A3308(const A: TVec3): TVec3;
procedure dep_004A3564(const A: TVec3; var R: TVec3);
procedure sub_00663B0C(A1, A2: Integer; A3, A4: Single; var X, Y: Single); stdcall;
implementation
procedure TO1.dep_007B3C28; begin end;
procedure TO1.dep_007B4520(const V: TVec3; var P: TVec3; A, B: Single); begin end;
function TG.dep_007060D8(A: Integer): TO1; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004A3308(const A: TVec3): TVec3; begin end;
procedure dep_004A3564(const A: TVec3; var R: TVec3); begin end;
procedure sub_00663B0C(A1, A2: Integer; A3, A4: Single; var X, Y: Single); stdcall;
var P, V18: TVec3; O1, O2: TO1;
begin
  O1 := dep_00705944.dep_007060D8(A1);
  O2 := dep_00705944.dep_007060D8(A2);
  if (O1 <> nil) and (O2 <> nil) then
  begin
    O2.dep_007B3C28;
    dep_004A3564(dep_004A3308(O2.F54), V18);
    O1.dep_007B4520(V18, P, A3, A4);
    X := P.X;
    Y := P.Z;
  end
  else
  begin
    X := 0;
    Y := 0;
  end;
end;
end.
