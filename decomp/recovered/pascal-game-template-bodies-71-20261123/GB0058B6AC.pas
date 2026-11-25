unit GB0058B6AC;
interface
type
TC4 = record R, G, B, A: Single; end;
TP = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: TC4;
end;
TV0058B6AC = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Integer;
  function dep_00425DDC: Integer;
  function dep_0058B658: TP;
  procedure sub_0058B6AC(N: Integer);
end;
implementation
function TV0058B6AC.dep_00425DDC: Integer; begin Result := 0; end;
function TV0058B6AC.dep_0058B658: TP; begin Result := nil; end;
procedure TV0058B6AC.sub_0058B6AC(N: Integer);
var Cnt, I: Integer; P: TP; C: TC4;
begin
  Cnt := N;
  if dep_00425DDC + Cnt > F20 then
    Cnt := F20 - dep_00425DDC;
  if Cnt > 0 then
    for I := 0 to Cnt - 1 do begin
      P := dep_0058B658;
      if P <> nil then begin
        P.F14 := Random;
        P.FC := Random * Pi * 2;
        P.F10 := (Random - 0.5) * Pi;
        C.R := (255 - Random(55)) / 255;
        C.G := (255 - Random(55)) / 255;
        C.B := (255 - Random(55)) / 255;
        C.A := (255 - Random(55)) / 255;
        P.F18 := C;
      end;
    end;
end;
end.
