unit GB006DE884;
// sym: sub_006DE884
interface
type
TOb = class(TObject)
  procedure V00; virtual; abstract;
procedure V01; virtual; abstract;
procedure V02; virtual; abstract;
procedure V03; virtual; abstract;
procedure V04; virtual; abstract;
procedure V05; virtual; abstract;
procedure V06; virtual; abstract;
procedure V07; virtual; abstract;
procedure V08; virtual; abstract;
procedure V09; virtual; abstract;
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
procedure V23; virtual; abstract;
procedure V24; virtual; abstract;
  function V64(B: Integer; X, Y, Z: PInteger): Boolean; virtual; abstract;
end;
function dep_006D87EC(A: Integer): TOb;
procedure sub_006DE884(A, B: Integer; X, Y, Z: PInteger); stdcall;
implementation
function dep_006D87EC(A: Integer): TOb; begin Result := nil; end;
procedure sub_006DE884(A, B: Integer; X, Y, Z: PInteger); stdcall;
var O: TOb;
begin
  O := dep_006D87EC(A);
  if O <> nil then O.V64(B, X, Y, Z)
  else begin X^ := 0; Y^ := 0; Z^ := 0; end;
end;
end.
