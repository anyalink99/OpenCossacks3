unit GB00611844;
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
  function V12(C: Integer; H: Pointer): Integer; virtual; abstract;
end;
function dep_00705944: TV;
function dep_004082BC(A: Integer; P: PChar): Pointer; stdcall;
function dep_00611920(C: Integer): Boolean; stdcall;
function sub_00611844(A: Integer; const S: AnsiString; C: Integer): Boolean; stdcall;
implementation
function dep_00705944: TV; begin Result := nil; end;
function dep_004082BC(A: Integer; P: PChar): Pointer; stdcall; begin Result := nil; end;
function dep_00611920(C: Integer): Boolean; stdcall; begin Result := False; end;
function sub_00611844(A: Integer; const S: AnsiString; C: Integer): Boolean; stdcall;
var H: Pointer;
begin
  try
    if A <> 0 then
    begin
      H := dep_004082BC(A, PChar(S));
      if H <> nil then
      begin
        if not dep_00611920(C) then
          Result := dep_00705944.V12(C, H) <> 0
        else
          Result := True;
      end
      else
        Result := False;
    end
    else
      Result := False;
  except
    Result := False;
  end;
end;
end.
