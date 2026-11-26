unit GB00730988;
interface
type
TW2 = class(TObject) end;
TW0 = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TW2;
end;
TY = class(TObject)
  procedure dep_00730498(P: TW2);
end;
TX = class(TObject)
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
  procedure V4C; virtual;
  function dep_00730968: TY;
  function sub_00730988(P: TW0): Boolean;
end;
implementation
function TW0.dep_008959B0: Integer; begin Result := 0; end;
function TW0.dep_00895D5C(I: Integer): TW2; begin Result := nil; end;
procedure TY.dep_00730498(P: TW2); begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.V14; begin end;
procedure TX.V15; begin end;
procedure TX.V16; begin end;
procedure TX.V17; begin end;
procedure TX.V18; begin end;
procedure TX.V4C; begin end;
function TX.dep_00730968: TY; begin Result := nil; end;
function TX.sub_00730988(P: TW0): Boolean;
var T: TW2; I: Integer;
begin
  if P <> nil then begin
    V4C;
    for I := 0 to P.dep_008959B0 - 1 do begin
      T := P.dep_00895D5C(I);
      dep_00730968.dep_00730498(T);
    end;
    Result := True;
  end else
    Result := False;
end;
end.
