unit GB0057B75C;
interface
type TMP0057B75C_F0 = procedure(P0: TObject) of object;
type
TV0057B75C = class;
TV0057B75C = class(TObject)
  Pad0: array[0..96] of Byte;
  F65: Boolean;
  Pad1: array[0..0] of Byte;
  F67: Boolean;
  Pad2: array[0..135] of Byte;
  FF0: TMP0057B75C_F0;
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
  procedure V15(P0: Integer); virtual;
  procedure sub_0057B75C;
end;
implementation
procedure TV0057B75C.V0;
begin end;
procedure TV0057B75C.V1;
begin end;
procedure TV0057B75C.V2;
begin end;
procedure TV0057B75C.V3;
begin end;
procedure TV0057B75C.V4;
begin end;
procedure TV0057B75C.V5;
begin end;
procedure TV0057B75C.V6;
begin end;
procedure TV0057B75C.V7;
begin end;
procedure TV0057B75C.V8;
begin end;
procedure TV0057B75C.V9;
begin end;
procedure TV0057B75C.V10;
begin end;
procedure TV0057B75C.V11;
begin end;
procedure TV0057B75C.V12;
begin end;
procedure TV0057B75C.V13;
begin end;
procedure TV0057B75C.V14;
begin end;
procedure TV0057B75C.V15(P0: Integer);
begin end;
procedure TV0057B75C.sub_0057B75C;
begin
  if Assigned(FF0) then begin
FF0(Self);
end;
  if not F65 then Exit;
  if F67 then Exit;
  V15(0);
end;
end.
