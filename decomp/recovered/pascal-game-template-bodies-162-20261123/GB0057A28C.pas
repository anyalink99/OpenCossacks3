unit GB0057A28C;
interface
type
TP = class(TObject)
  Pad0: array[0..519] of Byte;
  F20C: Byte;
  procedure M;
end;
procedure dep_00579554(B: Byte);
implementation
procedure dep_00579554(B: Byte); begin end;
procedure TP.M;
begin
  dep_00579554(F20C);
end;
end.
