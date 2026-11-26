unit GB00561528;
interface
type
TC004F6368 = class(TObject) end;
TL = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_004FB2F0(I: Integer): TObject;
end;
TM = class(TObject)
  Pad: array[0..$8-5] of Byte;
  F8: TL;
end;
TX = class(TObject)
  Pad: array[0..$60-5] of Byte;
  F60: TM;
  function sub_00561528: TObject;
end;
implementation
function TL.dep_004FB2F0(I: Integer): TObject; begin Result := nil; end;
function TX.sub_00561528: TObject;
var I: Integer;
begin
  Result := nil;
  for I := 0 to F60.F8.FC - 1 do
    if F60.F8.dep_004FB2F0(I) is TC004F6368 then begin
      Result := F60.F8.dep_004FB2F0(I);
      Break;
    end;
end;
end.
