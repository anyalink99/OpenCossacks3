unit GB0080B074;
interface
type
TV3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: Integer;
  FB0: Single;
  FB4: Single;
  Pad1: array[0..$C4-$B8-1] of Byte;
  FC4: Single;
  FC8: Single;
  Pad2: array[0..$E0-$CC-1] of Byte;
  FE0: Single;
  function dep_004CA690: TV3;
  function sub_0080B074: TV3;
end;
implementation
function TX.dep_004CA690: TV3; begin end;
function TX.sub_0080B074: TV3;
begin
  if FAC <> 0 then begin
    Result.X := FB0 * FC4 * 0.5;
    Result.Y := FE0;
    Result.Z := FB4 * FC8 * 0.5;
  end else
    Result := dep_004CA690;
end;
end.
