unit GB00830754;
interface
type
TCell = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: Integer;
end;
TCellArr = array[0..1000] of TCell;
PCellArr = ^TCellArr;
TRowArr = array[0..1000] of PCellArr;
PRowArr = ^TRowArr;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: PRowArr;
  function dep_0082EB4C(X, Y: Integer): Boolean;
  function dep_00830818(X, Y: Integer): Boolean;
  procedure sub_00830754(X, Y: Integer; var R: Boolean);
end;
procedure dep_0082DFF4(A, B: Integer; var C, D: Integer);
implementation
function TX.dep_0082EB4C(X, Y: Integer): Boolean; begin Result := False; end;
function TX.dep_00830818(X, Y: Integer): Boolean; begin Result := False; end;
procedure dep_0082DFF4(A, B: Integer; var C, D: Integer); begin end;
procedure TX.sub_00830754(X, Y: Integer; var R: Boolean);
var SA: Pointer absolute Self; YA: Pointer absolute Y; X0, X1, Y0, Y1, I, J: Integer; C: TCell;
begin
  if not dep_0082EB4C(X, Y) then Exit;
  dep_0082DFF4(X, 0, X0, X1);
  dep_0082DFF4(Y, 0, Y0, Y1);
  for I := X0 + X to X + X1 do
    for J := Y + Y0 to Y + Y1 do
      if dep_0082EB4C(I, J) then begin
        C := F30^[I shr 1]^[J shr 1];
        if (C <> nil) and (C.FA4 <> 0) then begin
          R := dep_00830818(I shr 1, J shr 1);
          Exit;
        end;
      end;
end;
end.
