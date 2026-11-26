//@TS.sub_007444F4
unit GB007444F4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TS = class(TObject)
  Pad: array[0..$10C-5] of Byte;
  F10C: Single;
  procedure sub_007444F4(P, Q: Pointer; A: Integer);
end;
function dep_004A368C(Q: Pointer; S: Single): TVec3;
procedure dep_004A2338(P: Pointer; const V: TVec3; A: Integer);
implementation
function dep_004A368C(Q: Pointer; S: Single): TVec3; begin end;
procedure dep_004A2338(P: Pointer; const V: TVec3; A: Integer); begin end;
procedure TS.sub_007444F4(P, Q: Pointer; A: Integer);
begin
  dep_004A2338(P, dep_004A368C(Q, F10C), A);
end;
end.
