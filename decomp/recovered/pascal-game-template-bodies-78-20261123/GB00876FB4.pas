unit GB00876FB4;
interface
type
{$A1}
TX = class(TObject)
  Pad0: array[0..$B0-$4-1] of Byte;
  FB0: Single;
  Pad1: array[0..$C2-$B4-1] of Byte;
  FC2: Boolean;
  Pad2: array[0..$C8-$C3-1] of Byte;
  FC8: Single;
  Pad3: array[0..$D0-$CC-1] of Byte;
  FD0: Single;
  FD4: Single;
  Pad4: array[0..$DC-$D8-1] of Byte;
  FDC: Single;
  Pad5: array[0..$E4-$E0-1] of Byte;
  FE4: Single;
  Pad6: array[0..$EC-$E8-1] of Byte;
  FEC: Single;
  FF0: Single;
  FF4: Single;
  FF8: Single;
  function sub_00876FB4: Single;
end;
{$A8}
function dep_004A6410(A, B: Single): Single;
function dep_004A2B6C(A, B, C: Single): Single;
implementation
function dep_004A6410(A, B: Single): Single; begin end;
function dep_004A2B6C(A, B, C: Single): Single; begin end;
function TX.sub_00876FB4: Single;
var
  V, T: Single;
begin
  V := FB0;
  if (FD0 > 0) and (FF8 - FF4 < FD0) then
  begin
    T := dep_004A6410((FF8 - FF4) / FD0, FD4);
    if FC2 and (FC8 <> V) then
      V := dep_004A2B6C(FC8, V, T);
  end
  else if (FEC > 0) and (FF8 - FF4 > FD0 + FDC) then
  begin
    T := dep_004A6410((FF8 - (FF4 + FD0 + FDC)) / FEC, FF0);
    if FC2 and (FE4 <> V) then
      V := dep_004A2B6C(V, FE4, T);
  end;
  Result := V;
end;
end.
