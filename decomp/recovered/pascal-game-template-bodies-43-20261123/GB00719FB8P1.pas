unit GB00719FB8P1;
interface
type
TW00719FB8_0 = class;
TV00719FB8 = class;
TW00719FB8_2 = class;
TW00719FB8_0 = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(P0: Integer): Integer;
end;
TV00719FB8 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  function dep_00719F98: Integer;
  procedure sub_00719FB8(A: TW00719FB8_0);
end;
TW00719FB8_2 = class(TObject)

end;
procedure dep_00719E94(P0: TObject; P1: Integer);
implementation
function TW00719FB8_0.dep_008959B0: Integer;
begin Result := 0; end;
function TW00719FB8_0.dep_00895D5C(P0: Integer): Integer;
begin Result := 0; end;
procedure TV00719FB8.V0;
begin end;
procedure TV00719FB8.V1;
begin end;
procedure TV00719FB8.V2;
begin end;
procedure TV00719FB8.V3;
begin end;
procedure TV00719FB8.V4;
begin end;
procedure TV00719FB8.V5;
begin end;
procedure TV00719FB8.V6;
begin end;
procedure TV00719FB8.V7;
begin end;
procedure TV00719FB8.V8;
begin end;
procedure TV00719FB8.V9;
begin end;
procedure TV00719FB8.V10;
begin end;
procedure TV00719FB8.V11;
begin end;
procedure TV00719FB8.V12;
begin end;
procedure TV00719FB8.V13;
begin end;
procedure TV00719FB8.V14;
begin end;
procedure TV00719FB8.V15;
begin end;
procedure TV00719FB8.V16;
begin end;
procedure TV00719FB8.V17;
begin end;
procedure TV00719FB8.V18;
begin end;
procedure TV00719FB8.V19;
begin end;
function TV00719FB8.dep_00719F98: Integer;
begin Result := 0; end;
procedure dep_00719E94(P0: TObject; P1: Integer);
begin end;
procedure TV00719FB8.sub_00719FB8(A: TW00719FB8_0);
var L0: Integer; L2: TW00719FB8_2; I1: Integer;
begin
  if A = nil then Exit;
  V19;
  L0 := A.dep_008959B0;
  for I1 := 0 to (L0 - 1) do begin
L2 := TW00719FB8_2(dep_00719F98);
dep_00719E94(L2, A.dep_00895D5C(I1));
end;
end;
end.
