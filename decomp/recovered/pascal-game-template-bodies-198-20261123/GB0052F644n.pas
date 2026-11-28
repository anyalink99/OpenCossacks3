unit GB0052F644n;
interface
type
TRec = packed record
  Pad: array[0..$14-1] of Byte;
  F14: Integer;
  Pad2: array[0..$38-$18-1] of Byte;
  F38: Byte;
end;
TRecArr = array[0..0] of TRec;
PRecArr = ^TRecArr;
TP = class(TObject)
  F4: PRecArr;
  F8: Integer;
end;
TX = class(TObject)
  function sub_0052F644(P: TP; B: Integer; var C: Integer): Integer;
end;
implementation
function TX.sub_0052F644(P: TP; B: Integer; var C: Integer): Integer;
var K: Byte; I: Integer;
begin
  Result := -1;
  C := -1;
  I := 0;
  while I < P.F8 do
  begin
    K := P.F4^[I].F38;
    if K = 4 then Inc(Result)
    else if K = 5 then Dec(Result)
    else if K = 2 then
    begin
      if P.F4^[I].F14 = B then
      begin
        C := I;
        Exit;
      end;
    end;
    Inc(I);
  end;
  Result := -1;
end;
end.
