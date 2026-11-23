unit GB0059DE7C;
interface
type
TW0059DE7C_0 = class;
TW0059DE7C_1 = class;
TV0059DE7C = class;
TW0059DE7C_3 = class;
TW0059DE7C_0 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: AnsiString;
  function dep_007E79C0: Boolean;
end;
TW0059DE7C_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TV0059DE7C = class(TObject)
  Pad0: array[0..179] of Byte;
  FB8: TW0059DE7C_1;
  FBC: TW0059DE7C_3;
  Pad1: array[0..51] of Byte;
  FF4: AnsiString;
  procedure sub_0059DE7C(A: TW0059DE7C_0);
end;
TW0059DE7C_3 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
implementation
function TW0059DE7C_0.dep_007E79C0: Boolean;
begin Result := False; end;
procedure TW0059DE7C_1.V0;
begin end;
procedure TW0059DE7C_1.V1;
begin end;
procedure TW0059DE7C_1.V2(P0: Integer);
begin end;
procedure TW0059DE7C_3.V0;
begin end;
procedure TW0059DE7C_3.V1;
begin end;
procedure TW0059DE7C_3.V2(P0: Integer);
begin end;
procedure TV0059DE7C.sub_0059DE7C(A: TW0059DE7C_0);
begin
  if not A.dep_007E79C0 then Exit;
  FB8.V2(A.F4);
  FBC.V2(A.F8);
  FF4 := A.FC;
end;
end.
