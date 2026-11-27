unit GB007EF9DCi;
interface
type
TL = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_004C49A8(I: Integer): TObject;
end;
TX = class(TObject)
  Pad: array[0..$A0-5] of Byte;
  FA0: TL;
  Pad2: array[0..3] of Byte;
  FA8: Integer;
  function GetAnimation: TObject;
end;
implementation
function TL.dep_004C49A8(I: Integer): TObject; begin Result := nil; end;
function TX.GetAnimation: TObject;
var I: Integer;
begin
  I := FA8;
  repeat
  Self := Self;
  if (I <> -1) and (I < FA0.FC) then
    Result := FA0.dep_004C49A8(I)
  else
    Result := nil;
  until True;
end;
end.
