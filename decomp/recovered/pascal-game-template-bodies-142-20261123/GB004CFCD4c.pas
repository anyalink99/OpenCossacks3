unit GB004CFCD4c;
interface
type
TA = array[0..0] of TObject;
PA = ^TA;
TP = class(TObject)
  Pad: array[0..$A0-5] of Byte;
  FA0: Integer;
end;
TL = class(TObject)
  Pad: array[0..$8-5] of Byte;
  F8: PA;
  FC: Integer;
end;
TX = class(TObject)
  Pad: array[0..$44-5] of Byte;
  F44: TL;
  procedure sub_004CFCD4(P: TP);
end;
implementation
procedure TX.sub_004CFCD4(P: TP);
var I, J: Integer;
begin
  for I := 0 to F44.FC - 1 do
    if F44.F8^[I] = nil then
    begin
      F44.F8^[I] := P;
      J := I + $4000;
      P.FA0 := J;
      Exit;
    end;
end;
end.
