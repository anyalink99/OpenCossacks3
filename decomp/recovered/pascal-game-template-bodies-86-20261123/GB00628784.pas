unit GB00628784;
interface
type
TVec3 = record X, Y, Z: Single; end;
TN = class(TObject)
  function dep_00890D28: TVec3;
  procedure dep_00890D00(const V: TVec3);
end;
TP = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TN;
end;
TX = class(TObject)
  F4: TP;
  F8: TVec3;
  procedure sub_00628784(P: TP);
end;
function dep_004A2338(const A, B: TVec3): TVec3;
implementation
function TN.dep_00890D28: TVec3; begin end;
procedure TN.dep_00890D00(const V: TVec3); begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure TX.sub_00628784(P: TP);
var R, V: TVec3;
begin
  if (P <> nil) and (F4 <> nil) then begin
    R := dep_004A2338(P.F44.dep_00890D28, F8);
    F4.F44.dep_00890D00(R);
  end;
end;
end.
