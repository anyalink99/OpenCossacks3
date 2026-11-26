unit GB005473EC;
interface
type
TE = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Single;
end;
PEA = ^TEA;
TEA = array[0..0] of TE;
TQ2 = class(TObject)
  F4: Pointer;
end;
TQ = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TQ2;
end;
PQA = ^TQA;
TQA = array[0..0] of TQ;
TLL = class(TObject)
  F4: Pointer;
  F8: PEA;
  FC: Integer;
end;
TLQ = class(TObject)
  F4: Pointer;
  F8: PQA;
end;
TL = class(TObject)
  F4: TLL;
  Pad0: array[0..$1C-9] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TX = class(TObject)
  F4: TL;
  F8: TLQ;
  function sub_005473EC(A: Single): Pointer;
end;
implementation
function TX.sub_005473EC(A: Single): Pointer;
var L: TL; P: PEA; I: Integer;
begin
  L := F4;
  if (A >= L.F1C) and (A < L.F24) then begin
    P := L.F4.F8;
    for I := L.F4.FC - 1 downto 0 do
      if A >= P^[I].F28 then begin
        Result := F8.F8^[I].F10.F4;
        Exit;
      end;
  end else Result := nil;
end;
end.