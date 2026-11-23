unit GB00839FDC;
interface
type
TW00839FDC_0 = class;
TV00839FDC = class;
TW00839FDC_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(var P0; P1: Integer); virtual;
end;
TV00839FDC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  procedure dep_008394B8(P0: TObject);
  procedure sub_00839FDC(A: TW00839FDC_0);
end;
implementation
procedure TW00839FDC_0.V0;
begin end;
procedure TW00839FDC_0.V1;
begin end;
procedure TW00839FDC_0.V2;
begin end;
procedure TW00839FDC_0.V3(var P0; P1: Integer);
begin end;
procedure TV00839FDC.dep_008394B8(P0: TObject);
begin end;
procedure TV00839FDC.sub_00839FDC(A: TW00839FDC_0);
begin
  if A = nil then Exit;
  dep_008394B8(A);
  A.V3(FC, 1);
  A.V3(F10, 4);
end;
end.
