unit GB00596D24I0;
interface
type
TW00596D24_0 = class;
TV00596D24 = class;
TW00596D24_2 = class;
TW00596D24_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): TW00596D24_2;
end;
TV00596D24 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00596D24_0;
  procedure sub_00596D24(A: Integer);
end;
TW00596D24_2 = class(TObject)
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
  procedure V12(P0: Integer); virtual;
end;
implementation
function TW00596D24_0.dep_0089DF30(P0: Integer): TW00596D24_2;
begin Result := nil; end;
procedure TW00596D24_2.V0;
begin end;
procedure TW00596D24_2.V1;
begin end;
procedure TW00596D24_2.V2;
begin end;
procedure TW00596D24_2.V3;
begin end;
procedure TW00596D24_2.V4;
begin end;
procedure TW00596D24_2.V5;
begin end;
procedure TW00596D24_2.V6;
begin end;
procedure TW00596D24_2.V7;
begin end;
procedure TW00596D24_2.V8;
begin end;
procedure TW00596D24_2.V9;
begin end;
procedure TW00596D24_2.V10;
begin end;
procedure TW00596D24_2.V11;
begin end;
procedure TW00596D24_2.V12(P0: Integer);
begin end;
procedure TV00596D24.sub_00596D24(A: Integer);
var I1: Integer;
begin
  for I1 := 0 to ((F14.FC) - 1) do begin
F14.dep_0089DF30(I1).V12(A);
end;
end;
end.
