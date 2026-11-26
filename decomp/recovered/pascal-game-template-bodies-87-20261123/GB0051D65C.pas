unit GB0051D65C;
interface
type
TRC = record X: Integer; end;
TY = class(TObject)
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
  function V16(P: Integer; Q: TRC; A: Byte; B: Integer): TObject; virtual;
end;
TX = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TY;
  procedure dep_005203DC(R: TObject);
  function sub_0051D65C(P: Integer; Q: TRC; A: Byte; B: Integer): TObject;
end;
implementation
procedure TY.V0; begin end;
procedure TY.V1; begin end;
procedure TY.V2; begin end;
procedure TY.V3; begin end;
procedure TY.V4; begin end;
procedure TY.V5; begin end;
procedure TY.V6; begin end;
procedure TY.V7; begin end;
procedure TY.V8; begin end;
procedure TY.V9; begin end;
procedure TY.V10; begin end;
procedure TY.V11; begin end;
procedure TY.V12; begin end;
procedure TY.V13; begin end;
procedure TY.V14; begin end;
procedure TY.V15; begin end;
function TY.V16(P: Integer; Q: TRC; A: Byte; B: Integer): TObject; begin Result := nil; end;
procedure TX.dep_005203DC(R: TObject); begin end;
function TX.sub_0051D65C(P: Integer; Q: TRC; A: Byte; B: Integer): TObject;
begin
  Result := F68.V16(P, Q, A, B);
  if Result <> nil then dep_005203DC(Result);
end;
end.
