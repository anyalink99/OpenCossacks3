unit GB004D0848I0;
interface
type
TV004D0848 = class;
TW004D0848_1 = class;
TW004D0848_2 = class;
TV004D0848 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: TW004D0848_1;
  function dep_004CFED4: Boolean;
  function dep_004CFEEC: Boolean;
  procedure sub_004D0848;
end;
TW004D0848_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): TW004D0848_2;
end;
TW004D0848_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(P0: TObject); virtual;
end;
implementation
function TV004D0848.dep_004CFED4: Boolean;
begin Result := False; end;
function TV004D0848.dep_004CFEEC: Boolean;
begin Result := False; end;
function TW004D0848_1.dep_0089DF30(P0: Integer): TW004D0848_2;
begin Result := nil; end;
procedure TW004D0848_2.V0;
begin end;
procedure TW004D0848_2.V1;
begin end;
procedure TW004D0848_2.V2;
begin end;
procedure TW004D0848_2.V3;
begin end;
procedure TW004D0848_2.V4(P0: TObject);
begin end;
procedure TV004D0848.sub_004D0848;
var I1: Integer;
begin
  if dep_004CFED4 then Exit;
  if F48 = nil then Exit;
  if dep_004CFEEC then Exit;
  for I1 := 0 to ((F48.FC) - 1) do begin
F48.dep_0089DF30(I1).V4(Self);
end;
end;
end.
