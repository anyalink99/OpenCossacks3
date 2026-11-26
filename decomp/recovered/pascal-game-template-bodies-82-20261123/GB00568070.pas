unit GB00568070;
interface
type
TL = class(TObject)
  procedure V0; virtual;
  procedure V4; virtual;
  procedure V8; virtual;
  procedure VC; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  function V18(I: Integer): Integer; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40; virtual;
  procedure V44; virtual;
  procedure V48; virtual;
  procedure V4C; virtual;
  procedure V50; virtual;
  function V54(P: Integer): Integer; virtual;
end;
TX = class(TObject)
  Pad: array[0..$24-5] of Byte;
  F24: TL;
  F28: Boolean;
  procedure dep_0056831C;
  function sub_00568070(P: Integer): Integer;
end;
implementation
procedure TL.V0; begin end;
procedure TL.V4; begin end;
procedure TL.V8; begin end;
procedure TL.VC; begin end;
procedure TL.V10; begin end;
procedure TL.V14; begin end;
function TL.V18(I: Integer): Integer; begin Result := 0; end;
procedure TL.V1C; begin end;
procedure TL.V20; begin end;
procedure TL.V24; begin end;
procedure TL.V28; begin end;
procedure TL.V2C; begin end;
procedure TL.V30; begin end;
procedure TL.V34; begin end;
procedure TL.V38; begin end;
procedure TL.V3C; begin end;
procedure TL.V40; begin end;
procedure TL.V44; begin end;
procedure TL.V48; begin end;
procedure TL.V4C; begin end;
procedure TL.V50; begin end;
function TL.V54(P: Integer): Integer; begin Result := 0; end;
procedure TX.dep_0056831C; begin end;
function TX.sub_00568070(P: Integer): Integer;
begin
  Self := Self; Self := Self; Self := Self;
  if P = 0 then begin
    Result := -1;
    Exit;
  end;
  if F28 then dep_0056831C;
  P := F24.V54(P);
  if P < 0 then Result := -1
  else Result := F24.V18(P);
end;
end.
