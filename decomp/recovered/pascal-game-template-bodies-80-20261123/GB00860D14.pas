//860D14 169 XTrigger.TXTriggerEvent.SetName TX.SetName
//keep ["TC0085F984"]
unit GB00860D14;
interface
type
TE = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: AnsiString;
end;
TC0085F984 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0086032C(I: Integer): TE;
end;
TX = class(TObject)
  F4: TObject;
  Pad0: array[0..$C-$8-1] of Byte;
  FC: AnsiString;
  procedure SetName(Value: AnsiString);
end;
implementation
function TC0085F984.dep_00425DDC: Integer; begin Result := 0; end;
function TC0085F984.dep_0086032C(I: Integer): TE; begin Result := nil; end;
procedure TX.SetName(Value: AnsiString);
var B: Boolean; L: TC0085F984; I: Integer;
begin
  B := True;
  L := F4 as TC0085F984;
  for I := 0 to L.dep_00425DDC - 1 do
    if L.dep_0086032C(I).FC = Value then
      B := False;
  if B and (Value <> '') then
    FC := Value;
end;
end.
