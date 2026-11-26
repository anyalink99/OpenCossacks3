unit GB0081C438;
//sym TX.sub_0081C438
interface
type
TX = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  FB4: Integer;
  Pad1: array[0..$18C-$B8-1] of Byte;
  F18C: Boolean;
  procedure sub_0081C438(V: Integer);
end;
function dep_004A69D8(X: Extended): Extended;
implementation
function dep_004A69D8(X: Extended): Extended; begin Result := 0; end;
procedure TX.sub_0081C438(V: Integer);
begin
  if V <> FB4 then
    if dep_004A69D8(Ln(V) / Ln(2)) = 0 then begin
      FB4 := V;
      F18C := True;
    end;
end;
end.
