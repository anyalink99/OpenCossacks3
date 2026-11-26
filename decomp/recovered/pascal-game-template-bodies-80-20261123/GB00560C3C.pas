unit GB00560C3C;
//M TX.sub_00560C3C
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: TVec3;
  Pad1: array[0..$20-$1C-1] of Byte;
  F20: Boolean;
  procedure dep_00560F50(var A, B: TVec3);
  procedure sub_00560C3C(var R: TVec3);
end;
function dep_004A6C14(A, B: Extended): Extended;
procedure dep_004A229C(var D: TVec3; const S: TVec3);
implementation
procedure TX.dep_00560F50(var A, B: TVec3); begin end;
function dep_004A6C14(A, B: Extended): Extended; begin Result := 0; end;
procedure dep_004A229C(var D: TVec3; const S: TVec3); begin end;
procedure TX.sub_00560C3C(var R: TVec3);
var A, B: TVec3;
begin
  if not F20 then begin
    dep_00560F50(A, B);
    F10.X := dep_004A6C14(Abs(A.X), Abs(B.X));
    F10.Y := dep_004A6C14(Abs(A.Y), Abs(B.Y));
    F10.Z := dep_004A6C14(Abs(A.Z), Abs(B.Z));
    F20 := True;
  end;
  dep_004A229C(R, F10);
end;
end.
