unit GB0055E218;
interface
type
TV0055E218 = class;
TV0055E218 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: Byte;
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
  procedure sub_0055E218(A: Byte);
end;
implementation
procedure TV0055E218.V0;
begin end;
procedure TV0055E218.V1;
begin end;
procedure TV0055E218.V2;
begin end;
procedure TV0055E218.V3;
begin end;
procedure TV0055E218.V4;
begin end;
procedure TV0055E218.V5;
begin end;
procedure TV0055E218.V6;
begin end;
procedure TV0055E218.V7;
begin end;
procedure TV0055E218.V8;
begin end;
procedure TV0055E218.V9;
begin end;
procedure TV0055E218.V10;
begin end;
procedure TV0055E218.V11;
begin end;
procedure TV0055E218.V12;
begin end;
procedure TV0055E218.V13(P0: TObject);
begin end;
procedure TV0055E218.sub_0055E218(A: Byte);
begin
  if A = F48 then Exit;
  F48 := A;
  V13(Self);
end;
end.
