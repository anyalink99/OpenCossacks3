unit GB006118C4;
interface
type TV = class(TObject)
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
  function V12(P, A: Integer): Integer; virtual; abstract;
end;
function dep_00705944: TV;
function dep_00611920(P: Integer): Boolean; stdcall;
function sub_006118C4(P, A: Integer): Boolean; stdcall;
implementation
function dep_00705944: TV; begin Result := nil; end;
function dep_00611920(P: Integer): Boolean; stdcall; begin Result := False; end;
function sub_006118C4(P, A: Integer): Boolean; stdcall;
begin
  try
    if not dep_00611920(P) then
      Result := dep_00705944.V12(P, A) <> 0
    else
      Result := True;
  except
    Result := False;
  end;
end;
end.
