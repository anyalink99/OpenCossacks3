unit GB0082AD50;
interface
type
TVec3 = array[0..2] of Single;
TVec4 = array[0..3] of Single;
TA8 = array[0..7] of TVec3;
PA8 = ^TA8;
TX = class(TObject)
  F4: TVec4;
  F14: TVec4;
  F24: TVec4;
  F34: TVec4;
  F44: TVec4;
  F54: TVec4;
  F64: TA8;
  FC4: TA8;
  Pad0: array[0..$130-$124-1] of Byte;
  F130: Single;
  procedure sub_0082AD50;
end;
procedure dep_004A7890(const A, B, C: TVec4; var R: TVec3);
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
implementation
procedure dep_004A7890(const A, B, C: TVec4; var R: TVec3); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure TX.sub_0082AD50;
var I: Integer; A, B: PA8;
begin
  A := @F64;
  dep_004A7890(F34, F54, F14, A^[0]);
  dep_004A7890(F34, F44, F14, A^[1]);
  dep_004A7890(F34, F44, F4, A^[2]);
  dep_004A7890(F34, F54, F4, A^[3]);
  dep_004A7890(F24, F54, F14, A^[4]);
  dep_004A7890(F24, F44, F14, A^[5]);
  dep_004A7890(F24, F44, F4, A^[6]);
  dep_004A7890(F24, F54, F4, A^[7]);
  B := @FC4;
  B^[0] := F64[4];
  B^[1] := F64[0];
  B^[2] := F64[3];
  B^[3] := F64[7];
  B^[4] := F64[5];
  B^[5] := F64[1];
  B^[6] := F64[2];
  B^[7] := F64[6];
  for I := 0 to 3 do
  begin
    B^[I + 4] := dep_004A2338(B^[I], dep_004A368C(dep_004A2504(B^[I + 4], B^[I]), F130));
  end;
end;
end.
