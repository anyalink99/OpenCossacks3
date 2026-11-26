unit GB0073EE34;
interface
type
TR20 = record A, B, C, D, E: Integer; end;
TX = class(TObject)
  Pad0: array[0..$B8-5] of Byte;
  FB8: Integer;
  FBC: Integer;
  FC0: TR20;
  FD4: Boolean;
  FD5: Boolean;
  procedure dep_0073DBDC(B: Byte);
  procedure sub_0073EE34(R: TR20; C: Boolean; A, B: Integer; F: Boolean);
end;
implementation
procedure TX.dep_0073DBDC(B: Byte); begin end;
procedure TX.sub_0073EE34(R: TR20; C: Boolean; A, B: Integer; F: Boolean);
begin
  dep_0073DBDC(10);
  FB8 := A;
  FBC := B;
  FD5 := F;
  FD4 := C;
  if F then
    FC0 := R;
end;
end.
