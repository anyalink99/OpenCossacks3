unit GB0080EC30;
interface
type
TCell = packed record F0: Integer; A: array[0..1, 0..1] of Byte; F8: Integer; FC: Boolean; end;
TM = class(TObject)
  function dep_0083068C(X, Y: Integer): Byte;
  procedure dep_0082ED00(X, Y: Integer; var C: TCell);
  procedure dep_0082ED4C(X, Y: Integer; var C: TCell);
end;
TX = class(TObject)
  Pad0: array[0..$C8-$4-1] of Byte;
  FC8: TM;
  Pad1: array[0..$D4-$CC-1] of Byte;
  FD4: Integer;
  FD8: Integer;
  function dep_0080E1A4(X, Y: Integer): Byte;
  function dep_0080E26C(X, Y: Integer; A, B: Integer): Boolean;
  function dep_0080E208(X, Y: Integer): Boolean;
  procedure sub_0080EC30(X, Y: Integer);
end;
function dep_0050FBA0(V, Lo, Hi: Integer): Boolean;
procedure dep_0082DFF4(V, Z: Integer; var A, B: Integer);
implementation
function TM.dep_0083068C(X, Y: Integer): Byte; begin Result := 0; end;
procedure TM.dep_0082ED00(X, Y: Integer; var C: TCell); begin end;
procedure TM.dep_0082ED4C(X, Y: Integer; var C: TCell); begin end;
function TX.dep_0080E1A4(X, Y: Integer): Byte; begin Result := 0; end;
function TX.dep_0080E26C(X, Y: Integer; A, B: Integer): Boolean; begin Result := False; end;
function TX.dep_0080E208(X, Y: Integer): Boolean; begin Result := False; end;
function dep_0050FBA0(V, Lo, Hi: Integer): Boolean; begin Result := False; end;
procedure dep_0082DFF4(V, Z: Integer; var A, B: Integer); begin end;
procedure TX.sub_0080EC30(X, Y: Integer);
var
  X0, X1, Y0, Y1: Integer;
  Found: Boolean;
  D: Byte;
  I, J: Integer;
  R: TCell;
  function dep_0080EAF8(I, J: Integer): Boolean;
  begin
    Result := (Self.FD4 = X) and (Y = I + J);
  end;
begin
  if not dep_0050FBA0(X, 0, FD4 * 2 - 1) then Exit;
  if not dep_0050FBA0(Y, 0, FD8 * 2 - 1) then Exit;
  with FC8 do D := Self.dep_0080E1A4(X, Y) - dep_0083068C(X, Y);
  dep_0082DFF4(X, 0, X0, X1);
  dep_0082DFF4(Y, 0, Y0, Y1);
  Found := False;
  if D = 1 then
  begin
    for I := X + X0 to X + X1 do
      for J := Y + Y0 to Y + Y1 do
        if dep_0080E26C(I, J, 0, 0) then
        begin
          Found := True;
          Break;
        end;
  end
  else if D = 0 then
    for I := X + X0 to X + X1 do
      for J := Y + Y0 to Y + Y1 do
        if dep_0080EAF8(I, J) then
        begin
          Found := True;
          Break;
        end;
  if Found then Exit;
  if not dep_0080E208(X, Y) then Exit;
  for I := X + X0 to X + X1 do
    for J := Y + Y0 to Y + Y1 do
      if dep_0050FBA0(I, 0, FD4 * 2 - 1) and dep_0050FBA0(J, 0, FD8 * 2) then
      begin
        FC8.dep_0082ED00(I shr 1, J shr 1, R);
        R.A[I and 1, J and 1] := 0;
        R.FC := True;
        FC8.dep_0082ED4C(I shr 1, J shr 1, R);
      end;
end;
end.
