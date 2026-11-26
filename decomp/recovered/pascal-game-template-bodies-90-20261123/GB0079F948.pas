unit GB0079F948;
interface
type
TI = class(TObject)
  Pad: array[0..$14B-4] of Byte;
  F14C: Single;
end;
TL = class(TObject)
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TI;
  procedure dep_0079AF04(I, J: Integer);
end;
TB = class(TObject)
  Pad: array[0..$C7-4] of Byte;
  FC8: Boolean;
end;
TX = class(TObject)
  Pad: array[0..$47-4] of Byte;
  F48: TL;
  function dep_0079F8A0(I: Integer): TB;
  procedure sub_0079F948;
end;
implementation
function TL.dep_0079AF6C: Integer; begin Result := 0; end;
function TL.dep_0079AF38(I: Integer): TI; begin Result := nil; end;
procedure TL.dep_0079AF04(I, J: Integer); begin end;
function TX.dep_0079F8A0(I: Integer): TB; begin Result := nil; end;
procedure TX.sub_0079F948;
var I, J, K: Integer;
begin
  for I := 0 to F48.dep_0079AF6C - 1 do
    for J := I + 1 to F48.dep_0079AF6C - 1 do
      if F48.dep_0079AF38(J).F14C > F48.dep_0079AF38(I).F14C then
        F48.dep_0079AF04(I, J);
  K := 0;
  for I := 0 to F48.dep_0079AF6C - 1 do
    if dep_0079F8A0(I).FC8 then
    begin
      F48.dep_0079AF04(I, K);
      Inc(K);
    end;
end;
end.
