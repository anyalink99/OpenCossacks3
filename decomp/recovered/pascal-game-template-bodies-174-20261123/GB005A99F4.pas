unit GB005A99F4;
interface
type
TO44 = class(TObject)
  Pad0: array[4..$1B] of Byte;
  F1C: Single;
end;
TG = class(TObject)
  function dep_005A8C14: Single;
end;
TP = class(TObject)
  Pad0: array[4..$43] of Byte;
  F44: TO44;
  Pad1: array[$48..$9F] of Byte;
  FA0: Integer;
  FA4: Integer;
  FA8: Integer;
  Pad2: array[$AC..$F3] of Byte;
  FF4: Single;
  Pad3: array[$F8..$277] of Byte;
  F278: Boolean;
  function dep_00868580(A: Byte; B: Boolean): Integer;
end;
TX = class(TP)
  function dep_005A9D1C: TG;
  function sub_005A99F4(A: Byte; B: Boolean): Integer;
end;
implementation
function TG.dep_005A8C14: Single; begin Result := 0; end;
function TP.dep_00868580(A: Byte; B: Boolean): Integer; begin Result := 0; end;
function TX.dep_005A9D1C: TG; begin Result := nil; end;
function TX.sub_005A99F4(A: Byte; B: Boolean): Integer;
var W: Integer;
begin
  W := FA0;
  if (W > FA8) and B and F278 then
  begin
    Result := 0;
    Result := Result;
    case A of
      0..3: dep_00868580(A, B);
      4: Result := Round(F44.F1C - dep_005A9D1C.dep_005A8C14 * (FA0 - FA8) * FF4);
      6: Result := Round(W div 2 * FF4 + F44.F1C - dep_005A9D1C.dep_005A8C14 * (FA0 - FA8) * FF4);
      5: Result := Round(W * FF4 + F44.F1C - dep_005A9D1C.dep_005A8C14 * (FA0 - FA8) * FF4);
      7: Result := Round(W * FF4 + F44.F1C - dep_005A9D1C.dep_005A8C14 * (FA0 - FA8) * FF4);
    end;
  end
  else
    Result := dep_00868580(A, B);
end;
end.
