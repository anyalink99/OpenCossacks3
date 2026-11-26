unit GB006DE808;
interface
type
TOb = class(TObject)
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
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V21; virtual; abstract;
  procedure V22; virtual; abstract;
  function V23(P: Integer): AnsiString; virtual; abstract;
end;
function dep_006D87EC(P: Integer): TOb;
function sub_006DE808(P1, P2: Integer): AnsiString; pascal;
implementation
function dep_006D87EC(P: Integer): TOb; begin Result := nil; end;
function sub_006DE808(P1, P2: Integer): AnsiString; pascal;
var O: TOb;
begin
  O := dep_006D87EC(P2);
  if O <> nil then Result := O.V23(P1)
  else Result := '';
end;
end.
