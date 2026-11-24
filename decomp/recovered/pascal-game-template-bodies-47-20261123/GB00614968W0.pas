unit GB00614968W0;
interface
type
TW00614968_0 = class;
TW00614968_1 = class;
TV00614968 = class;
TW00614968_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: Integer;
end;
TW00614968_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TV00614968 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: TW00614968_1;
  procedure dep_004C43E0(P0: TObject);
  procedure sub_00614968(A: TW00614968_0);
end;
TC00611D9C = class(TW00614968_0) end;
implementation
procedure TW00614968_1.V0;
begin end;
procedure TW00614968_1.V1;
begin end;
procedure TW00614968_1.V2(P0: Integer);
begin end;
procedure TV00614968.dep_004C43E0(P0: TObject);
begin end;
procedure TV00614968.sub_00614968(A: TW00614968_0);
begin
  if (A is TC00611D9C) then begin
with TW00614968_0(A) do begin
Self.F10.V2(F10);
Self.FC := FC;
end;
end;
  dep_004C43E0(A);
end;
end.
