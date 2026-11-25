unit GB00720DA0;
interface
type
TBytes = array[0..0] of Byte;
TV24 = record B: Byte; Pad: array[1..23] of Byte; end;
PBytes = ^TBytes;
TRows = array[0..0] of PBytes;
PRows = ^TRows;
TP = class(TObject)
  procedure dep_0059B854(X, Y: Integer; var V: TV24);
end;
TT = class(TObject)
  procedure dep_0082EC5C(X, Y: Integer; var V: TV24);
end;
TM = class;
TV = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TT;
  Pad1: array[0..$D4-$CC-1] of Byte;
  FD4: Integer;
  FD8: Integer;
  Pad2: array[0..$E8-$DC-1] of Byte;
  FE8: TM;
end;
TM = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TP;
  FAC: TP;
  FB0: TP;
  FB4: TP;
  FB8: TP;
  FBC: TP;
  FC0: TP;
  FC4: TP;
  Pad1: array[0..$114-$C8-1] of Byte;
  F114: TV;
  F118: Single;
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Boolean;
  Pad1: array[0..$A4-$2D-1] of Byte;
  FA4: array of array of Byte;
  function dep_0071D89C: TV;
  procedure sub_00720DA0;
end;
{$A8}
function dep_00439FEC(X: Extended): Integer;
implementation
{$R-}
procedure TP.dep_0059B854(X, Y: Integer; var V: TV24); begin end;
procedure TT.dep_0082EC5C(X, Y: Integer; var V: TV24); begin end;
function TX.dep_0071D89C: TV; begin Result := nil; end;
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
procedure TX.sub_00720DA0;
var W, H, B: Integer; M: TM; I, J: Integer; V: TV24; C: Byte;
begin
  W := dep_0071D89C.FD4;
  H := dep_0071D89C.FD8;
  B := dep_00439FEC(dep_0071D89C.FE8.F118);
  if F2C then begin
    M := dep_0071D89C.FE8;
    for I := 0 to W - 1 do
      for J := 0 to H - 1 do begin
        M.F114.FC8.dep_0082EC5C(I, J, V);
        C := V.B;
        FA4[B + I][B + J] := C;
      end;
    for I := 0 to B - 1 do
      for J := 0 to B - 1 do begin
        M.FA8.dep_0059B854(B - 1 - J, I, V);
        C := V.B;
        FA4[I][J] := C;
      end;
    for I := B to W + B - 1 do
      for J := 0 to B - 1 do begin
        M.FAC.dep_0059B854(B - 1 - J, I - B, V);
        C := V.B;
        FA4[I][J] := C;
      end;
    for I := W + B to B * 2 + W - 1 do
      for J := 0 to B - 1 do begin
        M.FB0.dep_0059B854(B - 1 - J, I - B - W, V);
        C := V.B;
        FA4[I][J] := C;
      end;
    for I := 0 to B - 1 do
      for J := B to H + B - 1 do begin
        M.FB4.dep_0059B854(H + B - 1 - J, I, V);
        C := V.B;
        FA4[I][J] := C;
      end;
    for I := W + B to B * 2 + W - 1 do
      for J := B to H + B - 1 do begin
        M.FB8.dep_0059B854(H + B - 1 - J, I - B - W, V);
        C := V.B;
        FA4[I][J] := C;
      end;
    for I := 0 to B - 1 do
      for J := H + B to B * 2 + H - 1 do begin
        M.FBC.dep_0059B854(B * 2 + H - 1 - J, I, V);
        C := V.B;
        FA4[I][J] := C;
      end;
    for I := B to W + B - 1 do
      for J := H + B to B * 2 + H - 1 do begin
        M.FC0.dep_0059B854(B * 2 + H - 1 - J, I - B, V);
        C := V.B;
        FA4[I][J] := C;
      end;
    for I := W + B to B * 2 + W - 1 do
      for J := H + B to B * 2 + H - 1 do begin
        M.FC4.dep_0059B854(B * 2 + H - 1 - J, I - B - W, V);
        C := V.B;
        FA4[I][J] := C;
      end;
  end else
    for I := 0 to W - 1 do
      for J := 0 to H - 1 do begin
        dep_0071D89C.FC8.dep_0082EC5C(I, J, V);
        C := V.B;
        FA4[I][J] := C;
      end;
end;
end.
