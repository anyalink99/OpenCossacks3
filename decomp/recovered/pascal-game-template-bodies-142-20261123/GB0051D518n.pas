unit GB0051D518n;
interface
type
TS = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  function V24(A: Integer; B, S: Boolean): Integer; virtual;
end;
TX = class(TObject)
  Pad: array[4..$67] of Byte;
  F68: TS;
  function dep_0051F9C0(A: Integer; B, S: Boolean): Integer;
  function sub_0051D518(A: Integer; B, S: Boolean): Integer;
end;
implementation
procedure TS.V00; begin end; procedure TS.V04; begin end; procedure TS.V08; begin end; procedure TS.V0C; begin end;
procedure TS.V10; begin end; procedure TS.V14; begin end; procedure TS.V18; begin end; procedure TS.V1C; begin end;
procedure TS.V20; begin end;
function TS.V24(A: Integer; B, S: Boolean): Integer; begin Result := 0; end;
function TX.dep_0051F9C0(A: Integer; B, S: Boolean): Integer; begin Result := 0; end;
function TX.sub_0051D518(A: Integer; B, S: Boolean): Integer;
var O: TS;
begin
  O := F68;
  try
    if F68 <> nil then
    begin
      F68 := nil;
      Result := O.V24(A, B, S);
    end
    else Result := dep_0051F9C0(A, B, S);
  finally
    F68 := O;
  end;
end;
end.
