unit GB0050C1D8;
interface
type
TV0050C1D8 = class;
TV0050C1D8 = class(TObject)
  Pad0: array[0..279] of Byte;
  F11C: Single;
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
  procedure sub_0050C1D8(A: Integer; B: Integer; S0: Single);
end;
function dep_004A6E64(P0: Integer; P1: Integer; P2: Single): Single; stdcall;
implementation
procedure TV0050C1D8.V0;
begin end;
procedure TV0050C1D8.V1;
begin end;
procedure TV0050C1D8.V2;
begin end;
procedure TV0050C1D8.V3;
begin end;
procedure TV0050C1D8.V4;
begin end;
procedure TV0050C1D8.V5;
begin end;
procedure TV0050C1D8.V6;
begin end;
procedure TV0050C1D8.V7;
begin end;
procedure TV0050C1D8.V8;
begin end;
procedure TV0050C1D8.V9;
begin end;
procedure TV0050C1D8.V10;
begin end;
procedure TV0050C1D8.V11;
begin end;
procedure TV0050C1D8.V12;
begin end;
procedure TV0050C1D8.V13(P0: TObject);
begin end;
function dep_004A6E64(P0: Integer; P1: Integer; P2: Single): Single; stdcall;
begin Result := 0; end;
procedure TV0050C1D8.sub_0050C1D8(A: Integer; B: Integer; S0: Single);
begin
  if F11C = S0 then Exit;
  F11C := dep_004A6E64(1148846080, 981668463, S0);
  V13(Self);
end;
end.
