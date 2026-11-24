unit GB0053D928I0;
interface
type
TW0053D928_0 = class;
TV0053D928 = class;
TW0053D928_2 = class;
TW0053D928_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  function dep_00424D50(P0: Integer): TW0053D928_2;
end;
TV0053D928 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: TW0053D928_0;
  procedure sub_0053D928;
end;
TW0053D928_2 = class(TObject)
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
  procedure V13(P0: TObject); virtual;
end;
implementation
function TW0053D928_0.dep_00424D50(P0: Integer): TW0053D928_2;
begin Result := nil; end;
procedure TW0053D928_2.V0;
begin end;
procedure TW0053D928_2.V1;
begin end;
procedure TW0053D928_2.V2;
begin end;
procedure TW0053D928_2.V3;
begin end;
procedure TW0053D928_2.V4;
begin end;
procedure TW0053D928_2.V5;
begin end;
procedure TW0053D928_2.V6;
begin end;
procedure TW0053D928_2.V7;
begin end;
procedure TW0053D928_2.V8;
begin end;
procedure TW0053D928_2.V9;
begin end;
procedure TW0053D928_2.V10;
begin end;
procedure TW0053D928_2.V11;
begin end;
procedure TW0053D928_2.V12;
begin end;
procedure TW0053D928_2.V13(P0: TObject);
begin end;
procedure TV0053D928.sub_0053D928;
var I1: Integer;
begin
  for I1 := ((F3C.F8) - 1) downto 0 do begin
F3C.dep_00424D50(I1).V13(Self);
end;
end;
end.
