unit GB0052E74C;
interface
type
TLst = class(TObject)
  procedure dep_0089DD90(P: TObject);
end;
TX = class;
TIt = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TObject;
end;
TD0052E9F4 = class(TIt) constructor dep_0052E9F4(P: Integer; O: TX; Prev: TIt); end;
TD0052E9F4C = class of TD0052E9F4;
TX = class(TObject)
  F4: TLst;
  F8: TIt;
  FC: TObject;
  function dep_0052E9A8(P: Integer): TIt;
  function sub_0052E74C(P: Integer): TIt;
end;
var dep_0052E5FC: TD0052E9F4C;
implementation
procedure TLst.dep_0089DD90(P: TObject); begin end;
constructor TD0052E9F4.dep_0052E9F4(P: Integer; O: TX; Prev: TIt); begin end;
function TX.dep_0052E9A8(P: Integer): TIt; begin Result := nil; end;
function TX.sub_0052E74C(P: Integer): TIt;
begin
  Result := nil;
  if dep_0052E9A8(P) = nil then begin
    Result := dep_0052E5FC.dep_0052E9F4(P, Self, F8);
    if Result <> nil then begin
      F4.dep_0089DD90(Result);
      F8 := Result;
      if FC = nil then FC := F8.F10;
    end;
  end;
end;
end.
