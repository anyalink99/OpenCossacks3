unit GB004AA888;
interface
type TA1 = array[0..536870911] of Byte; PA1 = ^TA1;
type
TV004AA888 = class;
TV004AA888 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  Pad1: array[0..15] of Byte;
  F24: Integer;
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
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16(P0: Integer); virtual;
  function sub_004AA888(A: Byte): Integer;
end;
implementation
procedure TV004AA888.V0;
begin end;
procedure TV004AA888.V1;
begin end;
procedure TV004AA888.V2;
begin end;
procedure TV004AA888.V3;
begin end;
procedure TV004AA888.V4;
begin end;
procedure TV004AA888.V5;
begin end;
procedure TV004AA888.V6;
begin end;
procedure TV004AA888.V7;
begin end;
procedure TV004AA888.V8;
begin end;
procedure TV004AA888.V9;
begin end;
procedure TV004AA888.V10;
begin end;
procedure TV004AA888.V11;
begin end;
procedure TV004AA888.V12;
begin end;
procedure TV004AA888.V13;
begin end;
procedure TV004AA888.V14;
begin end;
procedure TV004AA888.V15;
begin end;
procedure TV004AA888.V16(P0: Integer);
begin end;
function TV004AA888.sub_004AA888(A: Byte): Integer;
var L0: Integer;
begin
  L0 := F8;
  if L0 = FC then begin
V16((FC + F10));
end;
  PA1(F24)^[L0] := A;
  F8 := (F8 + 1);
  Result := L0;
end;
end.
