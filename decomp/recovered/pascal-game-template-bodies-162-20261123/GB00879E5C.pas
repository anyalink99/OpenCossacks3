unit GB00879E5C;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TP = class(TObject)
  Pad0: array[0..59] of Byte;
  FV: TVec4;
  procedure M(const V: TVec4);
end;
implementation
procedure TP.M(const V: TVec4);
begin
  FV := V;
end;
end.
