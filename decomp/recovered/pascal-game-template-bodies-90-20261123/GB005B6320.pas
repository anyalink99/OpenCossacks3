unit GB005B6320;
interface
type
TD = class(TObject)
  procedure dep_005B4544(N: Integer);
  procedure dep_005B47B0(const S: AnsiString);
  procedure dep_005B41B8(A: Integer; B: Integer; C: Integer);
  procedure dep_005B3D2C;
end;
TG = class(TObject)
  Pad: array[0..$8F-4] of Byte;
  F90: Integer;
end;
TX = class(TObject)
  F4: Integer;
  F8: TG;
  Pad: array[0..$7F-$C] of Byte;
  F80: Integer;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual;
  function V13: AnsiString; virtual;
  procedure sub_005B6320;
end;
function dep_005B3D08: TD;
implementation
procedure TD.dep_005B4544(N: Integer); begin end;
procedure TD.dep_005B47B0(const S: AnsiString); begin end;
procedure TD.dep_005B41B8(A: Integer; B: Integer; C: Integer); begin end;
procedure TD.dep_005B3D2C; begin end;
function dep_005B3D08: TD; begin Result := nil; end;
procedure TX.V0; begin end; procedure TX.V1; begin end; procedure TX.V2; begin end; procedure TX.V3; begin end;
procedure TX.V4; begin end; procedure TX.V5; begin end; procedure TX.V6; begin end; procedure TX.V7; begin end;
procedure TX.V8; begin end; procedure TX.V9; begin end; procedure TX.V10; begin end; procedure TX.V11; begin end;
procedure TX.V12; begin end;
function TX.V13: AnsiString; begin end;
procedure TX.sub_005B6320;
var O: TD; S: AnsiString;
begin
  O := nil;
  try
    O := dep_005B3D08;
    O.dep_005B4544($1E4);
    S := V13;
    O.dep_005B47B0(S);
    O.dep_005B41B8(F80, 0, F8.F90);
  finally
    O.dep_005B3D2C;
  end;
end;
end.
