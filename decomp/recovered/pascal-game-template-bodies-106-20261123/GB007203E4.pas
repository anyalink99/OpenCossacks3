unit GB007203E4;
interface
type
TArr = array[0..11, 0..1] of Byte;
TBytes = array[0..0] of Byte; PBytes = ^TBytes;
TRows = array[0..0] of PBytes; PRows = ^TRows;
TT = class(TObject) procedure dep_0059B854(A, B: Integer; var C: TArr); procedure dep_0059B8A4(A, B: Integer; var C: TArr); end;
TM = class(TObject) procedure dep_0082EC5C(A, B: Integer; var C: TArr); procedure dep_0082ECAC(A, B: Integer; var C: TArr); end;
T114 = class(TObject) Pad0: array[0..$C8-5] of Byte; FC8: TM; end;
TE8 = class(TObject) Pad0: array[0..$A8-5] of Byte; FA8, FAC, FB0, FB4, FB8, FBC, FC0, FC4: TT; Pad1: array[0..$114-$C8-1] of Byte; F114: T114; F118: Single; end;
TG = class(TObject) Pad0: array[0..$C8-5] of Byte; FC8: TM; Pad1: array[0..$D4-$CC-1] of Byte; FD4, FD8: Integer; Pad2: array[0..$E8-$DC-1] of Byte; FE8: TE8; end;
TX = class(TObject) Pad0: array[0..$2C-5] of Byte; F2C: Boolean; Pad1: array[0..$A4-$2D-1] of Byte; FA4: PRows;
  function dep_0071D89C: TG;
  procedure sub_007203E4;
end;
function dep_00439FEC(X: Extended): Integer;
implementation
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
function TX.dep_0071D89C: TG; begin Result := nil; end;
procedure TT.dep_0059B854(A, B: Integer; var C: TArr); begin end;
procedure TT.dep_0059B8A4(A, B: Integer; var C: TArr); begin end;
procedure TM.dep_0082EC5C(A, B: Integer; var C: TArr); begin end;
procedure TM.dep_0082ECAC(A, B: Integer; var C: TArr); begin end;
procedure TX.sub_007203E4;
var W, H: Integer; Obj: TE8; Arr: TArr; I, J, R: Integer;
begin
  W := dep_0071D89C.FD4;
  H := dep_0071D89C.FD8;
  R := dep_00439FEC(dep_0071D89C.FE8.F118);
  if F2C then begin
  Obj := dep_0071D89C.FE8;
  for I := 0 to W * 2 - 1 do
    for J := 0 to H * 2 - 1 do begin
      Obj.F114.FC8.dep_0082EC5C(I div 2, J div 2, Arr);
      Arr[I mod 2, J mod 2] := FA4^[(I + 1) div 2 + R]^[(J + 1) div 2 + R];
      Obj.F114.FC8.dep_0082ECAC(I div 2, J div 2, Arr);
    end;
  for I := 0 to R * 2 - 1 do
    for J := 0 to R * 2 - 1 do begin
      Obj.FA8.dep_0059B854(R - 1 - J div 2, I div 2, Arr);
      Arr[(J + 1) mod 2, I mod 2] := FA4^[(I + 1) div 2]^[(J + 1) div 2];
      Obj.FA8.dep_0059B8A4(R - 1 - J div 2, I div 2, Arr);
    end;
  for I := R * 2 to (W + R) * 2 - 1 do
    for J := 0 to R * 2 - 1 do begin
      Obj.FAC.dep_0059B854(R - 1 - J div 2, I div 2 - R, Arr);
      Arr[(J + 1) mod 2, I mod 2] := FA4^[(I + 1) div 2]^[(J + 1) div 2];
      Obj.FAC.dep_0059B8A4(R - 1 - J div 2, I div 2 - R, Arr);
    end;
  for I := (W + R) * 2 to (R * 2 + W) * 2 - 1 do
    for J := 0 to R * 2 - 1 do begin
      Obj.FB0.dep_0059B854(R - 1 - J div 2, I div 2 - R - W, Arr);
      Arr[(J + 1) mod 2, I mod 2] := FA4^[(I + 1) div 2]^[(J + 1) div 2];
      Obj.FB0.dep_0059B8A4(R - 1 - J div 2, I div 2 - R - W, Arr);
    end;
  for I := 0 to R * 2 - 1 do
    for J := R * 2 to (H + R) * 2 - 1 do begin
      Obj.FB4.dep_0059B854(H + R - 1 - J div 2, I div 2, Arr);
      Arr[(J + 1) mod 2, I mod 2] := FA4^[(I + 1) div 2]^[(J + 1) div 2];
      Obj.FB4.dep_0059B8A4(H + R - 1 - J div 2, I div 2, Arr);
    end;
  for I := (W + R) * 2 to (R * 2 + W) * 2 - 1 do
    for J := R * 2 to (H + R) * 2 - 1 do begin
      Obj.FB8.dep_0059B854(H + R - 1 - J div 2, I div 2 - R - W, Arr);
      Arr[(J + 1) mod 2, I mod 2] := FA4^[(I + 1) div 2]^[(J + 1) div 2];
      Obj.FB8.dep_0059B8A4(H + R - 1 - J div 2, I div 2 - R - W, Arr);
    end;
  for I := 0 to R * 2 - 1 do
    for J := (H + R) * 2 to (R * 2 + H) * 2 - 1 do begin
      Obj.FBC.dep_0059B854(R * 2 + H - 1 - J div 2, I div 2, Arr);
      Arr[(J + 1) mod 2, I mod 2] := FA4^[(I + 1) div 2]^[(J + 1) div 2];
      Obj.FBC.dep_0059B8A4(R * 2 + H - 1 - J div 2, I div 2, Arr);
    end;
  for I := R * 2 to (W + R) * 2 - 1 do
    for J := (H + R) * 2 to (R * 2 + H) * 2 - 1 do begin
      Obj.FC0.dep_0059B854(R * 2 + H - 1 - J div 2, I div 2 - R, Arr);
      Arr[(J + 1) mod 2, I mod 2] := FA4^[(I + 1) div 2]^[(J + 1) div 2];
      Obj.FC0.dep_0059B8A4(R * 2 + H - 1 - J div 2, I div 2 - R, Arr);
    end;
  for I := (W + R) * 2 to (R * 2 + W) * 2 - 1 do
    for J := (H + R) * 2 to (R * 2 + H) * 2 - 1 do begin
      Obj.FC4.dep_0059B854(R * 2 + H - 1 - J div 2, I div 2 - R - W, Arr);
      Arr[(J + 1) mod 2, I mod 2] := FA4^[(I + 1) div 2]^[(J + 1) div 2];
      Obj.FC4.dep_0059B8A4(R * 2 + H - 1 - J div 2, I div 2 - R - W, Arr);
    end;
  end else begin
  for I := 0 to W * 2 - 1 do
    for J := 0 to H * 2 - 1 do begin
      dep_0071D89C.FC8.dep_0082EC5C(I div 2, J div 2, Arr);
      Arr[I mod 2, J mod 2] := FA4^[(I + 1) div 2]^[(J + 1) div 2];
      dep_0071D89C.FC8.dep_0082ECAC(I div 2, J div 2, Arr);
    end;
  end;
end;
end.
