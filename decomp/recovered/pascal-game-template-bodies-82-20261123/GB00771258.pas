unit GB00771258;
interface
type
TE = class(TObject)
  F4: Single;
end;
TA = array[0..1000] of TE;
PA = ^TA;
TL = class(TObject)
  F4: Integer;
  F8: PA;
  FC: Integer;
end;
TX = class(TObject)
  Pad: array[0..$39C-5] of Byte;
  F39C: TL;
  function sub_00771258: Integer;
end;
implementation
function TX.sub_00771258: Integer;
var I, N: Integer;
begin
  N := F39C.FC;
  if N > 0 then begin
    Result := 0;
    for I := 1 to N - 1 do
      if F39C.F8^[I].F4 < F39C.F8^[Result].F4 then Result := I;
  end else
    Result := -1;
end;
end.
