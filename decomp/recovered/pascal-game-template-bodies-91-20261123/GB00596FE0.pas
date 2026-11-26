unit GB00596FE0;
//SYM sub_00596FE0
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TVArr = array[0..100000] of TVec3;
PVArr = ^TVArr;
TA = class(TObject) F4: Integer; F8: Integer; Pad: array[$C..$23] of Byte; F24: PVArr; end;
TC = class(TObject)
  procedure dep_004A96C4;
  procedure dep_004A9C10(P: Pointer);
end;
procedure sub_00596FE0(A: TA; B: Pointer; C: TC);
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A3528(B: Pointer; const V: TVec3): Extended;
implementation
procedure TC.dep_004A96C4; begin end;
procedure TC.dep_004A9C10(P: Pointer); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A3528(B: Pointer; const V: TVec3): Extended; begin Result := 0; end;
procedure sub_00596FE0(A: TA; B: Pointer; C: TC);
var D, Best: Single; BI, I, J: Integer; P: PVArr; V: TVec3;
begin
  if (A <> nil) and (C <> nil) and (A.F8 > 0) then
  begin
    P := A.F24;
    C.dep_004A96C4;
    C.dep_004A9C10(P);
    I := 0;
    while I <= A.F8 - 2 do
    begin
      Best := -1;
      BI := I + 1;
      for J := I + 1 to A.F8 - 1 do
      begin
        V := dep_004A2504(P^[J], P^[I]);
        D := dep_004A3528(B, V);
        if D >= Best then
        begin
          Best := D;
          BI := J;
        end;
      end;
      C.dep_004A9C10(@P^[BI]);
      I := BI;
    end;
  end;
end;
end.
