unit GB004AA990;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TX = class(TObject)
  procedure dep_004AA958(const R: TVec4);
  procedure sub_004AA990(X, Y, Z, A: Single);
end;
procedure dep_004A5DCC(const V: array of Single; var R: TVec4; A: Single);
implementation
procedure TX.dep_004AA958(const R: TVec4); begin end;
procedure dep_004A5DCC(const V: array of Single; var R: TVec4; A: Single); begin end;
procedure TX.sub_004AA990(X, Y, Z, A: Single);
var R: TVec4;
begin
  dep_004A5DCC([X, Y, Z], R, A);
  dep_004AA958(R);
end;
end.
