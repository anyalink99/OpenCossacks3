unit GB005DEFC0;
interface
type
PWideString = ^WideString;
TI = class(TObject)
  function dep_005DED98(A: Integer): WideString;
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  F4: TL;
  function sub_005DEFC0(I: Integer; A: Integer): WideString;
end;
var dep_008FBEE4: PWideString;
implementation
function TI.dep_005DED98(A: Integer): WideString; begin end;
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function TX.sub_005DEFC0(I: Integer; A: Integer): WideString;
begin
  if (I >= 0) and (I < F4.FC) then
    Result := F4.dep_0089DF30(I).dep_005DED98(A)
  else
    Result := dep_008FBEE4^;
end;
end.
