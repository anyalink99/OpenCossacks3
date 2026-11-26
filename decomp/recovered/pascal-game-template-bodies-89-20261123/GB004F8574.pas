//@TS.sub_004F8574
unit GB004F8574;
interface
type
TI = class(TObject)
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v13; virtual;
  procedure v14; virtual;
  procedure v15; virtual;
  procedure v16; virtual;
  procedure v17; virtual;
  procedure v18; virtual;
  procedure v19; virtual;
  procedure v20; virtual;
  function v54(X: Pointer): Pointer; virtual;
end;
TS = class(TObject)
  F4: Integer;
  F8: Pointer;
  FC: Integer;
  function dep_004F8538(I: Integer): TI;
  function sub_004F8574(X: Pointer): Pointer;
end;
implementation
procedure TI.v0; begin end;
procedure TI.v1; begin end;
procedure TI.v2; begin end;
procedure TI.v3; begin end;
procedure TI.v4; begin end;
procedure TI.v5; begin end;
procedure TI.v6; begin end;
procedure TI.v7; begin end;
procedure TI.v8; begin end;
procedure TI.v9; begin end;
procedure TI.v10; begin end;
procedure TI.v11; begin end;
procedure TI.v12; begin end;
procedure TI.v13; begin end;
procedure TI.v14; begin end;
procedure TI.v15; begin end;
procedure TI.v16; begin end;
procedure TI.v17; begin end;
procedure TI.v18; begin end;
procedure TI.v19; begin end;
procedure TI.v20; begin end;
function TI.v54(X: Pointer): Pointer; begin Result := nil; end;
function TS.dep_004F8538(I: Integer): TI; begin Result := nil; end;
function TS.sub_004F8574(X: Pointer): Pointer;
var I: Integer;
begin
  Result := nil;
  for I := 0 to FC - 1 do begin
    Result := dep_004F8538(I).v54(X);
    if Result <> nil then Exit;
  end;
end;
end.
