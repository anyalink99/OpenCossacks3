unit GB00726AE8;
interface
type
TBA = array[0..$7FFFFFF] of Byte;
PBA = ^TBA;
TRows = array[0..$FFFFFF] of PBA;
PRows = ^TRows;
T82 = class(TObject)
  function dep_0082EDCC(I, J: Integer): Single;
  procedure dep_0082EE04(I, J: Integer; V: Single);
end;
TE8 = class(TObject) Pd: array[0..$118-5] of Byte; F118: Single; end;
T71 = class(TObject)
  Pd: array[0..$C8-5] of Byte; FC8: T82; Pd2: array[0..$D4-$CC-1] of Byte;
  FD4, FD8: Integer; Pd3: array[0..$E8-$DC-1] of Byte; FE8: TE8;
end;
TX = class(TObject)
  Pd: array[0..$B0-5] of Byte; FB0: PRows;
  function dep_0071D89C: T71;
  procedure sub_00726AE8(PX, PY: Integer; N: Integer; R: Single);
end;
function dep_00439FEC(const E: Extended): Integer;
function dep_004A6B30(A, B, C: Single): Boolean;
implementation
function dep_00439FEC(const E: Extended): Integer; begin Result := 0; end;
function dep_004A6B30(A, B, C: Single): Boolean; begin Result := False; end;
function T82.dep_0082EDCC(I, J: Integer): Single; begin Result := 0; end;
procedure T82.dep_0082EE04(I, J: Integer; V: Single); begin end;
function TX.dep_0071D89C: T71; begin Result := nil; end;
procedure TX.sub_00726AE8(PX, PY: Integer; N: Integer; R: Single);
var I: Integer; Off, W, H, CX, CY: Integer; V: Single; K, J: Integer; 
begin
  W := dep_0071D89C.FD4;
  H := dep_0071D89C.FD8;
  Off := dep_00439FEC(dep_0071D89C.FE8.F118);
  CX := PX + W div 2;
  CY := -PY + H div 2;
  for K := 0 to N - 1 do
    for I := CX - dep_00439FEC(R) to dep_00439FEC(R) + CX do
      for J := CY - dep_00439FEC(R) to CY + dep_00439FEC(R) do
      begin
        if (FB0^[Off + I]^[Off + J] <> 0) and (Sqr(I - CX) + Sqr(J - CY) < Sqr(R)) then
          if dep_004A6B30(I, 1, W - 1) then
            if dep_004A6B30(J, 1, H - 1) then
              begin
                with dep_0071D89C.FC8 do
                begin
                  V := (dep_0082EDCC(I, J) + dep_0082EDCC(I - 1, J) + dep_0082EDCC(I + 1, J) + dep_0082EDCC(I, J - 1) + dep_0082EDCC(I, J + 1)) / 5;
                  dep_0082EE04(I, J, V);
                end;
              end;
      end;
end;
end.
