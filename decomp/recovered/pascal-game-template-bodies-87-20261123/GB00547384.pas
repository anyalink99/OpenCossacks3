unit GB00547384;
interface
type
TPA = array[0..0] of Pointer;
PPA = ^TPA;
TI = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Single;
end;
TL = class(TObject)
  F4: Integer;
  F8: PPA;
  FC: Integer;
end;
TA = class(TObject)
  F4: TL;
  G8: Integer;
  FC: Single;
  F10: Integer;
  F14: Single;
end;
TQ = class(TObject)
  F4: TObject;
end;
TR = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TQ;
end;
TX = class(TObject)
  F4: TA;
  F8: TL;
  function sub_00547384(A: Single): TObject;
end;
implementation
function TX.sub_00547384(A: Single): TObject;
var L: PPA; I: Integer;
begin
  with F4 do
    if (A >= FC) and (A < F14) then begin
      L := F4.F8;
      for I := F4.FC - 1 downto 0 do
        if A >= TI(L^[I]).F18 then begin
          Result := TR(Self.F8.F8^[I]).FC.F4;
          Break;
        end;
    end else
      Result := nil;
end;
end.
