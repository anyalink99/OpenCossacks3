unit GB00790888I0;
interface
type
TW00790888_0 = class;
TV00790888 = class;
TW00790888_2 = class;
TW00790888_0 = class(TObject)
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
  procedure V14(P0: Integer); virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
end;
TV00790888 = class(TObject)
  function dep_0078FFF4: Integer;
  function dep_0078F8E4(P0: Integer): TW00790888_2;
  procedure sub_00790888(A: TW00790888_0; B: Byte);
end;
TW00790888_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..11] of Byte;
  F1C: Byte;
end;
implementation
procedure TW00790888_0.V0;
begin end;
procedure TW00790888_0.V1;
begin end;
procedure TW00790888_0.V2;
begin end;
procedure TW00790888_0.V3;
begin end;
procedure TW00790888_0.V4;
begin end;
procedure TW00790888_0.V5;
begin end;
procedure TW00790888_0.V6;
begin end;
procedure TW00790888_0.V7;
begin end;
procedure TW00790888_0.V8;
begin end;
procedure TW00790888_0.V9;
begin end;
procedure TW00790888_0.V10;
begin end;
procedure TW00790888_0.V11;
begin end;
procedure TW00790888_0.V12;
begin end;
procedure TW00790888_0.V13;
begin end;
procedure TW00790888_0.V14(P0: Integer);
begin end;
procedure TW00790888_0.V15;
begin end;
procedure TW00790888_0.V16;
begin end;
procedure TW00790888_0.V17;
begin end;
function TV00790888.dep_0078FFF4: Integer;
begin Result := 0; end;
function TV00790888.dep_0078F8E4(P0: Integer): TW00790888_2;
begin Result := nil; end;
procedure TV00790888.sub_00790888(A: TW00790888_0; B: Byte);
var L0: Integer; I1: Integer;
begin
  if A = nil then Exit;
  A.V17;
  L0 := dep_0078FFF4;
  for I1 := 0 to (L0 - 1) do begin
if dep_0078F8E4(I1).F1C = (B) then begin
A.V14(dep_0078F8E4(I1).FC);
end;
end;
end;
end.
