unit GB00749C90;
interface
type
TV00749C90 = class;
TW00749C90_1 = class;
TW00749C90_2 = class;
TV00749C90 = class(TObject)
  procedure dep_00425D38;
  procedure dep_00749EB8;
  function dep_00425DE4(P0: Integer): TW00749C90_2;
  procedure sub_00749C90(A: TW00749C90_1);
end;
TW00749C90_1 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00749CEC(P0: Integer): Integer;
end;
TW00749C90_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TC00748CA8 = class(TW00749C90_1) end;
implementation
procedure TV00749C90.dep_00425D38;
begin end;
procedure TV00749C90.dep_00749EB8;
begin end;
function TV00749C90.dep_00425DE4(P0: Integer): TW00749C90_2;
begin Result := nil; end;
function TW00749C90_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TW00749C90_1.dep_00749CEC(P0: Integer): Integer;
begin Result := 0; end;
procedure TW00749C90_2.V0;
begin end;
procedure TW00749C90_2.V1;
begin end;
procedure TW00749C90_2.V2(P0: Integer);
begin end;
procedure TV00749C90.sub_00749C90(A: TW00749C90_1);
var L0: Integer; I1: Integer;
begin
  dep_00425D38;
  if not (A is TC00748CA8) then Exit;
  L0 := A.dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
dep_00749EB8;
dep_00425DE4(I1).V2(A.dep_00749CEC(I1));
end;
end;
end.
