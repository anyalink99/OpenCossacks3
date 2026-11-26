unit GB0050ACA8;
interface
type
TCS = (cs0, cs1, cs2, cs3, csDesigning, cs5, cs6, cs7);
TX = class(TObject)
  Pad: array[0..$1C-5] of Byte;
  F1C: set of TCS;
  Pad2: array[0..$38-$1D-1] of Byte;
  F38: Double;
  F40: Boolean;
  Pad3: array[0..$58-$41-1] of Byte;
  F58: Double;
  Pad4: array[0..$B0-$60-1] of Byte;
  FB0: Double;
  function dep_0050B644: Double;
  procedure dep_0050AC78;
  procedure sub_0050ACA8(Value: Boolean);
end;
implementation
function TX.dep_0050B644: Double; begin Result := 0; end;
procedure TX.dep_0050AC78; begin end;
procedure TX.sub_0050ACA8(Value: Boolean);
begin
  if F40 <> Value then begin
    if Value and (F38 = 0) then Exit;
    F40 := Value;
    if not (csDesigning in F1C) then begin
      if F40 then F58 := F58 + dep_0050B644 - FB0
      else FB0 := dep_0050B644;
      dep_0050AC78;
    end;
  end;
end;
end.
