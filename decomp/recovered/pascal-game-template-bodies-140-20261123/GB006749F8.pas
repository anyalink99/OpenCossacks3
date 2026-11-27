unit GB006749F8;
// sym: sub_006749F8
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
procedure V25; virtual; abstract;
procedure V26; virtual; abstract;
procedure V27; virtual; abstract;
procedure V28; virtual; abstract;
procedure V29; virtual; abstract;
procedure V30; virtual; abstract;
procedure V31; virtual; abstract;
procedure V32; virtual; abstract;
  function V84(O: TOb): Integer; virtual; abstract;
end;
TM = class(TObject)
  function dep_007061C8(N: Integer): TOb;
end;
function dep_00705944: TM;
procedure sub_006749F8(A, B: Integer); stdcall;
implementation
function TM.dep_007061C8(N: Integer): TOb; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
procedure sub_006749F8(A, B: Integer); stdcall;
var O1, O2: TOb;
begin
  O1 := dep_00705944.dep_007061C8(A);
  O2 := dep_00705944.dep_007061C8(B);
  repeat
    if (O1 <> nil) and (O2 <> nil) then O1.V84(O2);
  until True;
end;
end.
