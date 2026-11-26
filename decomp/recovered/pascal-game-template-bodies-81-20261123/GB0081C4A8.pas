unit GB0081C4A8;
interface
type
TX = class(TObject)
  Pad0: array[0..$B8-5] of Byte;
  FB8: Integer;
  Pad1: array[0..$18C-$BC-1] of Byte;
  F18C: Boolean;
  procedure sub_0081C4A8(V: Integer);
end;
function dep_004A69D8(X: Extended): Extended;
implementation
function dep_004A69D8(X: Extended): Extended; begin Result := 0; end;
procedure TX.sub_0081C4A8(V: Integer);
begin
  if V <> FB8 then
    if dep_004A69D8(Ln(V) / Ln(2.0)) = 0 then begin
      FB8 := V;
      F18C := True;
    end;
end;
end.
