unit GB006DE668f;
interface
type
TQ0 = class(TObject)
  procedure V0; virtual;
  procedure V4; virtual;
  procedure V8; virtual;
  procedure VC; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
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
  procedure V54; virtual;
  procedure V58; virtual;
  procedure V5C; virtual;
  procedure V60; virtual;
  procedure V64; virtual;
  procedure V68(O: TObject); virtual;
end;
TQ = class(TQ0)
  procedure V68(O: TObject); override;
end;
function dep_006D88C4(A: Integer): TObject;
function dep_006D87EC(B: Integer): TQ;
function sub_006DE668(A, B: Integer): Boolean; pascal;
implementation
procedure TQ0.V0; begin end; procedure TQ0.V4; begin end; procedure TQ0.V8; begin end; procedure TQ0.VC; begin end;
procedure TQ0.V10; begin end; procedure TQ0.V14; begin end; procedure TQ0.V18; begin end; procedure TQ0.V1C; begin end;
procedure TQ0.V20; begin end; procedure TQ0.V24; begin end; procedure TQ0.V28; begin end; procedure TQ0.V2C; begin end;
procedure TQ0.V30; begin end; procedure TQ0.V34; begin end; procedure TQ0.V38; begin end; procedure TQ0.V3C; begin end;
procedure TQ0.V40; begin end; procedure TQ0.V44; begin end; procedure TQ0.V48; begin end; procedure TQ0.V4C; begin end;
procedure TQ0.V50; begin end; procedure TQ0.V54; begin end; procedure TQ0.V58; begin end; procedure TQ0.V5C; begin end;
procedure TQ0.V60; begin end; procedure TQ0.V64; begin end; procedure TQ0.V68(O: TObject); begin end;
procedure TQ.V68(O: TObject); begin end;
function dep_006D88C4(A: Integer): TObject; begin Result := nil; end;
function dep_006D87EC(B: Integer): TQ; begin Result := nil; end;
function sub_006DE668(A, B: Integer): Boolean; pascal;
var O: TObject; Q: TQ;
begin
  Result := False;
  O := dep_006D88C4(A);
  if O <> nil then
  begin
    Q := dep_006D87EC(B);
    if Q <> nil then
    begin
      Q.V68(O);
      Result := True;
    end;
  end;
end;
end.
