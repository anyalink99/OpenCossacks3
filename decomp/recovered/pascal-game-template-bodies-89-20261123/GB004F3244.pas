unit GB004F3244;
interface
type
TVec3 = record X, Y, Z: Single; end;
TM = class(TObject)
  procedure dep_004F2DAC(var Mn, Mx: TVec3);
end;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TM;
  PadAC: Integer;
  FB0: TVec3;
  procedure sub_004F3244(var P: TVec3);
end;
implementation
procedure TM.dep_004F2DAC(var Mn, Mx: TVec3); begin end;
function dep_004A6C14(A, B: Extended): Extended; begin Result := 0; end;
procedure dep_004A229C(var A: TVec3; const B: TVec3); begin end;
procedure TX.sub_004F3244(var P: TVec3);
var Mn, Mx: TVec3;
begin
  if FB0.X < 0 then begin
    FA8.dep_004F2DAC(Mn, Mx);
    FB0.X := dep_004A6C14(Abs(Mn.X), Abs(Mx.X));
    FB0.Y := dep_004A6C14(Abs(Mn.Y), Abs(Mx.Y));
    FB0.Z := dep_004A6C14(Abs(Mn.Z), Abs(Mx.Z));
  end;
  dep_004A229C(P, FB0);
end;
end.