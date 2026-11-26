unit GB008645B4;
interface
type
TI = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  function V12: Integer; virtual; abstract;
end;
TX = class(TObject)
  function dep_00863B54: Integer;
  function dep_00863AA0(I: Integer): TI;
  function sub_008645B4: Integer;
end;
implementation
function TX.dep_00863B54: Integer; begin Result := 0; end;
function TX.dep_00863AA0(I: Integer): TI; begin Result := nil; end;
function TX.sub_008645B4: Integer;
var I: Integer;
begin
  Result := 0;
  for I := dep_00863B54 - 1 downto 0 do
    Inc(Result, dep_00863AA0(I).V12);
end;
end.
