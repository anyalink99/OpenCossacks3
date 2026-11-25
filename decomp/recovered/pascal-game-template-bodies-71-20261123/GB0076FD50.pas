unit GB0076FD50;
//META {"keep_classes": ["TC0086724C"]}
interface
type
TL = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TObject;
end;
TC0086724C = class(TObject) end;
TV0076FD50 = class(TL)
  Pad0: array[0..$2AB] of Byte;
  F2B0: TL;
  F2B4: TL;
  F2B8: TL;
  procedure dep_00770BB8(O: TObject);
  procedure sub_0076FD50;
end;
implementation
function TL.dep_004C9D90: Integer; begin Result := 0; end;
function TL.dep_004C9D70(I: Integer): TObject; begin Result := nil; end;
procedure TV0076FD50.dep_00770BB8(O: TObject); begin end;
procedure TV0076FD50.sub_0076FD50;
var I: Integer;
begin
  for I := F2B0.dep_004C9D90 - 1 downto 0 do
    if F2B0.dep_004C9D70(I) is TC0086724C then dep_00770BB8(F2B0.dep_004C9D70(I));
  for I := F2B4.dep_004C9D90 - 1 downto 0 do
    if F2B4.dep_004C9D70(I) is TC0086724C then dep_00770BB8(F2B4.dep_004C9D70(I));
  for I := F2B8.dep_004C9D90 - 1 downto 0 do
    if F2B8.dep_004C9D70(I) is TC0086724C then dep_00770BB8(F2B8.dep_004C9D70(I));
  for I := dep_004C9D90 - 1 downto 0 do
    if dep_004C9D70(I) is TC0086724C then dep_00770BB8(dep_004C9D70(I));
end;
end.
