unit GB00629F90;
interface
type
TW00629F90_0 = class;
TV00629F90 = class;
TW00629F90_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV00629F90 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  procedure dep_004C43E0(P0: TObject);
  procedure sub_00629F90(A: TW00629F90_0);
end;
TC00613680 = class(TW00629F90_0) end;
implementation
procedure TV00629F90.dep_004C43E0(P0: TObject);
begin end;
procedure TV00629F90.sub_00629F90(A: TW00629F90_0);
begin
  if (A is TC00613680) then begin
FC := A.FC;
end;
  dep_004C43E0(A);
end;
end.
