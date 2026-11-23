unit GB008D37FC;
interface
type
TW008D37FC_0 = class;
TW008D37FC_1 = class;
TW008D37FC_2 = class;
TV008D37FC = class;
TW008D37FC_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  function V7: Boolean; virtual;
end;
TW008D37FC_1 = class(TObject)
  Pad0: array[0..355] of Byte;
  F168: TW008D37FC_2;
end;
TW008D37FC_2 = class(TObject)
  function dep_00434E60: TW008D37FC_0;
end;
TV008D37FC = class(TObject)
  Pad0: array[0..755] of Byte;
  F2F8: TW008D37FC_1;
  procedure dep_00475C58(P0: Integer);
  procedure sub_008D37FC;
end;
implementation
procedure TW008D37FC_0.V0;
begin end;
procedure TW008D37FC_0.V1;
begin end;
procedure TW008D37FC_0.V2;
begin end;
procedure TW008D37FC_0.V3;
begin end;
procedure TW008D37FC_0.V4;
begin end;
procedure TW008D37FC_0.V5;
begin end;
procedure TW008D37FC_0.V6;
begin end;
function TW008D37FC_0.V7: Boolean;
begin Result := False; end;
function TW008D37FC_2.dep_00434E60: TW008D37FC_0;
begin Result := nil; end;
procedure TV008D37FC.dep_00475C58(P0: Integer);
begin end;
procedure TV008D37FC.sub_008D37FC;
begin
  if not F2F8.F168.dep_00434E60.V7 then Exit;
  dep_00475C58(0);
end;
end.
