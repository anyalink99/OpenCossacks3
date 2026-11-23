unit GB0051D484;
interface
type
TV0051D484 = class;
TW0051D484_1 = class;
TV0051D484 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  procedure dep_0051F950;
  function dep_0051F980: Integer;
  function dep_0051F958(P0: Integer): TW0051D484_1;
  procedure sub_0051D484;
end;
TW0051D484_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
end;
implementation
procedure TV0051D484.dep_0051F950;
begin end;
function TV0051D484.dep_0051F980: Integer;
begin Result := 0; end;
function TV0051D484.dep_0051F958(P0: Integer): TW0051D484_1;
begin Result := nil; end;
procedure TW0051D484_1.V0;
begin end;
procedure TW0051D484_1.V1;
begin end;
procedure TW0051D484_1.V2;
begin end;
procedure TW0051D484_1.V3;
begin end;
procedure TW0051D484_1.V4;
begin end;
procedure TW0051D484_1.V5;
begin end;
procedure TW0051D484_1.V6;
begin end;
procedure TW0051D484_1.V7;
begin end;
procedure TW0051D484_1.V8;
begin end;
procedure TV0051D484.sub_0051D484;
var L0: Integer; I1: Integer;
begin
  if (F10 and 4) <> 0 then Exit;
  dep_0051F950;
  L0 := dep_0051F980;
  for I1 := (L0 - 1) downto 0 do begin
dep_0051F958(I1).V8;
end;
end;
end.
