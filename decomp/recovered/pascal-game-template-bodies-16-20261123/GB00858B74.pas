unit GB00858B74;
interface
type
TV00858B74 = class;
TW00858B74_1 = class;
TV00858B74 = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure sub_00858B74(A: TW00858B74_1);
end;
TW00858B74_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(var P0; P1: Integer); virtual;
end;
implementation
procedure TW00858B74_1.V0;
begin end;
procedure TW00858B74_1.V1;
begin end;
procedure TW00858B74_1.V2;
begin end;
procedure TW00858B74_1.V3(var P0; P1: Integer);
begin end;
procedure TV00858B74.sub_00858B74(A: TW00858B74_1);
begin
  if Pointer(A) = nil then Exit;
  A.V3(F4, 4);
  A.V3(F8, 64);
end;
end.
