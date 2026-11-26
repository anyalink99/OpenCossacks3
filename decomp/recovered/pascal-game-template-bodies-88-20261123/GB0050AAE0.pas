unit GB0050AAE0;
interface
type
TP = class(TObject)
  constructor Create;
end;
TX = class(TP)
  Pad0: array[0..$38-5] of Byte;
  F38: Double;
  Pad1: array[0..$44-$40-1] of Byte;
  F44: Integer;
  Pad2: Byte;
  F49: Boolean;
  Pad3: array[0..$58-$4A-1] of Byte;
  F58: Double;
  Pad4: array[0..$94-$60-1] of Byte;
  F94: Integer;
  F98: Boolean;
  Pad5: array[0..$B0-$99-1] of Byte;
  FB0: Double;
  function dep_0050B644: Double;
  procedure dep_0050AE20(V: Boolean);
  procedure dep_0050ACA8(V: Boolean);
  constructor Create;
end;
implementation
constructor TP.Create; begin end;
function TX.dep_0050B644: Double; begin end;
procedure TX.dep_0050AE20(V: Boolean); begin end;
procedure TX.dep_0050ACA8(V: Boolean); begin end;
constructor TX.Create;
begin
  inherited Create;
  F49 := True;
  FB0 := dep_0050B644;
  F58 := FB0;
  F38 := 1;
  F44 := -1;
  F94 := 0;
  F98 := False;
  dep_0050AE20(True);
  dep_0050ACA8(True);
end;
end.
