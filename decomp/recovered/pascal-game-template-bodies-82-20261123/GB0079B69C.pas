unit GB0079B69C;
interface
type
TE = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
end;
TL = class(TObject)
  function dep_0079AF38(I: Integer): TE;
  procedure dep_0079AF04(I: Integer; J: Integer);
  function dep_0079AF6C: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TL;
  procedure sub_0079B69C;
end;
implementation
function TL.dep_0079AF38(I: Integer): TE; begin Result := nil; end;
procedure TL.dep_0079AF04(I: Integer; J: Integer); begin end;
function TL.dep_0079AF6C: Integer; begin Result := 0; end;
procedure TX.sub_0079B69C;
var I, J, V: Integer;
begin
  I := 0;
  while I < F34.dep_0079AF6C - 1 do begin
    V := F34.dep_0079AF38(I).F1C;
    J := I + 1;
    if V > F34.dep_0079AF38(J).F1C then begin
      F34.dep_0079AF04(I, J);
      I := I - 2;
    end;
    Inc(I);
    if I < 0 then I := 0;
  end;
end;
end.
