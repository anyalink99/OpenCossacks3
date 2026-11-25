unit GB00876E48;
interface
type
{$A1}
TX = class(TObject)
  Pad0: array[0..$C1-$4-1] of Byte;
  FC1: Boolean;
  Pad1: array[0..$C4-$C2-1] of Byte;
  FC4: Single;
  Pad2: array[0..$D0-$C8-1] of Byte;
  FD0: Single;
  FD4: Single;
  Pad3: array[0..$DC-$D8-1] of Byte;
  FDC: Single;
  FE0: Single;
  Pad4: array[0..$EC-$E4-1] of Byte;
  FEC: Single;
  FF0: Single;
  FF4: Single;
  FF8: Single;
  function sub_00876E48: Single;
end;
{$A8}
function dep_004A6410(A, B: Single): Single;
function dep_004A2B6C(A, B, C: Single): Single;
implementation
function dep_004A6410(A, B: Single): Single; begin end;
function dep_004A2B6C(A, B, C: Single): Single; begin end;
function TX.sub_00876E48: Single;
var
  V, T: Single;
begin
  V := 1;
  if (FD0 > 0) and (FF8 - FF4 < FD0) then
  begin
    T := dep_004A6410((FF8 - FF4) / FD0, FD4);
    if FC1 and (FC4 <> 1) then
      V := dep_004A2B6C(V * FC4, V, T);
  end
  else if (FEC > 0) and (FF8 - FF4 > FD0 + FDC) then
  begin
    T := dep_004A6410((FF8 - (FF4 + FD0 + FDC)) / FEC, FF0);
    if FC1 and (FE0 <> 1) then
      V := dep_004A2B6C(V, V * FE0, T);
  end;
  Result := V;
end;
end.
