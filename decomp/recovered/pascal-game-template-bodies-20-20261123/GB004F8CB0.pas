unit GB004F8CB0;
interface
type
TV004F8CB0 = class;
TW004F8CB0_1 = class;
TW004F8CB0_2 = class;
TV004F8CB0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW004F8CB0_2;
  F14: Integer;
  function sub_004F8CB0: Integer;
end;
TW004F8CB0_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  function V4: Integer; virtual;
end;
TW004F8CB0_2 = class(TObject)
  function dep_004F8404(P0: Integer): TW004F8CB0_1;
end;
implementation
procedure TW004F8CB0_1.V0;
begin end;
procedure TW004F8CB0_1.V1;
begin end;
procedure TW004F8CB0_1.V2;
begin end;
procedure TW004F8CB0_1.V3;
begin end;
function TW004F8CB0_1.V4: Integer;
begin Result := 0; end;
function TW004F8CB0_2.dep_004F8404(P0: Integer): TW004F8CB0_1;
begin Result := nil; end;
function TV004F8CB0.sub_004F8CB0: Integer;
begin
  if F14 = 0 then begin
F14 := F10.dep_004F8404(0).V4;
end;
  Result := F14;
end;
end.
