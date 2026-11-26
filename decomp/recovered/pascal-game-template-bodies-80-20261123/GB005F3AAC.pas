unit GB005F3AAC;
interface
type
T188 = class(TObject)
  function dep_007B049C: Integer;
end;
T18C = class(TObject)
  Pad0: array[0..$A8-4-1] of Byte;
  FA8: Integer;
end;
TIt = class(TObject)
  Pad0: array[0..$98-4-1] of Byte;
  F98: TObject;
  Pad1: array[0..$188-$9C-1] of Byte;
  F188: T188;
  F18C: T18C;
end;
TL = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TIt;
  procedure sub_005F3AAC(X: Integer);
end;
implementation
function T188.dep_007B049C: Integer; begin Result := 0; end;
function TL.dep_004C9D90: Integer; begin Result := 0; end;
function TL.dep_004C9D70(I: Integer): TIt; begin Result := nil; end;
procedure TL.sub_005F3AAC(X: Integer);
var I: Integer;
begin
  for I := dep_004C9D90 - 1 downto 0 do
    if dep_004C9D70(I).F98 = Self then
      if ((dep_004C9D70(I).F188 <> nil) and (dep_004C9D70(I).F188.dep_007B049C = X)) or
         ((dep_004C9D70(I).F18C <> nil) and (dep_004C9D70(I).F18C.FA8 = X)) then
        dep_004C9D70(I).Free;
end;
end.
