unit GB00842698;
interface
type
TW00842698_0 = class;
TV00842698 = class;
TW00842698_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
end;
TV00842698 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..11] of Byte;
  F1C: Integer;
  Pad2: array[0..11] of Byte;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  procedure dep_00839488(P0: TObject);
  procedure sub_00842698(A: TW00842698_0);
end;
implementation
procedure TW00842698_0.V0;
begin end;
procedure TW00842698_0.V1;
begin end;
procedure TW00842698_0.V2;
begin end;
procedure TW00842698_0.V3;
begin end;
procedure TW00842698_0.V4(var P0; P1: Integer);
begin end;
procedure TV00842698.dep_00839488(P0: TObject);
begin end;
procedure TV00842698.sub_00842698(A: TW00842698_0);
begin
  if A = nil then Exit;
  dep_00839488(A);
  A.V4(FC, 16);
  A.V4(F1C, 16);
  A.V4(F2C, 1);
  A.V4(F30, 4);
  A.V4(F34, 4);
  A.V4(F38, 1);
  A.V4(F3C, 4);
  A.V4(F40, 4);
  A.V4(F44, 1);
  A.V4(F48, 4);
  A.V4(F4C, 4);
end;
end.
