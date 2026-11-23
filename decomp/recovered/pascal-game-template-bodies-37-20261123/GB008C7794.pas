unit GB008C7794;
interface
type
TW008C7794_0 = class;
TW008C7794_1 = class;
TW008C7794_2 = class;
TV008C7794 = class;
TW008C7794_4 = class;
TW008C7794_5 = class;
TW008C7794_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  function V7: AnsiString; virtual;
end;
TW008C7794_1 = class(TObject)
  Pad0: array[0..575] of Byte;
  F244: TW008C7794_0;
end;
TW008C7794_2 = class(TObject)
  F4: TW008C7794_5;
  F8: TW008C7794_1;
end;
TV008C7794 = class(TObject)
  Pad0: array[0..1275] of Byte;
  F500: Byte;
  function dep_008C70D8: TW008C7794_2;
  procedure dep_008C3EF0;
  procedure sub_008C7794(A: Integer; B: Integer);
end;
TW008C7794_4 = class(TObject)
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
  procedure V11(const P0: AnsiString); virtual;
end;
TW008C7794_5 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW008C7794_4;
end;
implementation
procedure TW008C7794_0.V0;
begin end;
procedure TW008C7794_0.V1;
begin end;
procedure TW008C7794_0.V2;
begin end;
procedure TW008C7794_0.V3;
begin end;
procedure TW008C7794_0.V4;
begin end;
procedure TW008C7794_0.V5;
begin end;
procedure TW008C7794_0.V6;
begin end;
function TW008C7794_0.V7: AnsiString;
begin Result := ''; end;
function TV008C7794.dep_008C70D8: TW008C7794_2;
begin Result := nil; end;
procedure TV008C7794.dep_008C3EF0;
begin end;
procedure TW008C7794_4.V0;
begin end;
procedure TW008C7794_4.V1;
begin end;
procedure TW008C7794_4.V2;
begin end;
procedure TW008C7794_4.V3;
begin end;
procedure TW008C7794_4.V4;
begin end;
procedure TW008C7794_4.V5;
begin end;
procedure TW008C7794_4.V6;
begin end;
procedure TW008C7794_4.V7;
begin end;
procedure TW008C7794_4.V8;
begin end;
procedure TW008C7794_4.V9;
begin end;
procedure TW008C7794_4.V10;
begin end;
procedure TW008C7794_4.V11(const P0: AnsiString);
begin end;
procedure TV008C7794.sub_008C7794(A: Integer; B: Integer);
begin
  dep_008C70D8.F4.F20.V11(dep_008C70D8.F8.F244.V7);
  F500 := 1;
  dep_008C3EF0;
end;
end.
