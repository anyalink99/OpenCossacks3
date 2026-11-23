unit GB0050C214;
interface
type
TV0050C214 = class;
TV0050C214 = class(TObject)
  Pad0: array[0..283] of Byte;
  F120: Single;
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
  procedure sub_0050C214(A: Integer; B: Integer; S0: Single);
end;
function dep_004A6E64(P0: Integer; P1: Integer; P2: Single): Single; stdcall;
implementation
procedure TV0050C214.V0;
begin end;
procedure TV0050C214.V1;
begin end;
procedure TV0050C214.V2;
begin end;
procedure TV0050C214.V3;
begin end;
procedure TV0050C214.V4;
begin end;
procedure TV0050C214.V5;
begin end;
procedure TV0050C214.V6;
begin end;
procedure TV0050C214.V7;
begin end;
procedure TV0050C214.V8;
begin end;
procedure TV0050C214.V9;
begin end;
procedure TV0050C214.V10;
begin end;
procedure TV0050C214.V11;
begin end;
procedure TV0050C214.V12;
begin end;
procedure TV0050C214.V13(P0: TObject);
begin end;
function dep_004A6E64(P0: Integer; P1: Integer; P2: Single): Single; stdcall;
begin Result := 0; end;
procedure TV0050C214.sub_0050C214(A: Integer; B: Integer; S0: Single);
begin
  if F120 = S0 then Exit;
  F120 := dep_004A6E64(1092616192, 1036831949, S0);
  V13(Self);
end;
end.
