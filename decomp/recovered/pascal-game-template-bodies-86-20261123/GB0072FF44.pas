unit GB0072FF44;
interface
type
TEntry = record S: string; X: Integer; end;
TP = class(TObject)
  function dep_00896B1C(const Name: string; Def: Single): Single;
  function dep_00896BAC(const Name: string; X: Integer): string;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  Pad1: array[0..3] of Byte;
  F1C: array[0..3] of TEntry;
  procedure sub_0072FF44(P: TP);
end;
function dep_005768DC(K: Byte): string;
implementation
function TP.dep_00896B1C(const Name: string; Def: Single): Single; begin Result := 0; end;
function TP.dep_00896BAC(const Name: string; X: Integer): string; begin end;
function dep_005768DC(K: Byte): string; begin end;
procedure TX.sub_0072FF44(P: TP);
var K: Byte;
begin
  if P <> nil then begin
    FC := P.dep_00896B1C('MinAngle', 0);
    F10 := P.dep_00896B1C('MaxAngle', 0);
    F14 := P.dep_00896B1C('Probability', 0);
    for K := 0 to 3 do
      F1C[K].S := P.dep_00896BAC(dep_005768DC(K) + 'tilename', 0);
  end;
end;
end.
