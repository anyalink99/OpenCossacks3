unit GB0089254C;
interface
type
TE = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
end;
TArr = array[0..0] of TE;
PArr = ^TArr;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
end;
var dep_008FB2F8: TL; dep_008FB2F4: TE;
function sub_0089254C: Integer;
implementation
function sub_0089254C: Integer;
var I: Integer;
begin
  if dep_008FB2F8 <> nil then begin
    Result := 0;
    for I := 0 to dep_008FB2F8.FC - 1 do
      Result := Result + dep_008FB2F8.F8^[I].F14;
  end else if dep_008FB2F4 <> nil then
    Result := dep_008FB2F4.F14
  else
    Result := 0;
end;
end.
