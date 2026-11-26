unit GB0088FB34;
interface
type
TX = class(TObject)
  Pad0: array[0..$128-5] of Byte;
  F128: Byte;
  Pad1: array[0..$12C-$129-1] of Byte;
  F12C: Single;
  procedure sub_0088FB34(B: Byte; V: Single);
end;
var
  dep_008FB18C: array[0..255] of Cardinal;
procedure dep_004AFC64(P: Cardinal; V: Single); stdcall;
implementation
procedure dep_004AFC64(P: Cardinal; V: Single); stdcall; begin end;
procedure TX.sub_0088FB34(B: Byte; V: Single);
begin
  if (B <> F128) or (F12C <> V) then begin
    F128 := B;
    F12C := V;
    dep_004AFC64(dep_008FB18C[B], V);
  end;
end;
end.
