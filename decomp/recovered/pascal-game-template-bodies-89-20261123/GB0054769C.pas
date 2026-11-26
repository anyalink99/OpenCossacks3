unit GB0054769C;
interface
type
TI = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Single;
end;
TArr = array[0..0] of TI;
PArr = ^TArr;
TL = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PArr;
  FC: Integer;
end;
TA = class(TObject)
  F4: TL;
end;
TX = class(TObject)
  F4: TA;
  function sub_0054769C: Single;
end;
implementation
function TX.sub_0054769C: Single;

begin

  with F4 do Result := F4.F8^[F4.FC - 1].F18;
end;
end.
