unit GB0074A368;
interface
type
TV0074A368 = class;
TW0074A368_1 = class;
TW0074A368_2 = class;
TV0074A368 = class(TObject)
  procedure dep_00425C8C(P0: TObject);
  function dep_00425DDC: Integer;
  procedure dep_0074A3D0;
  function dep_00425DE4(P0: Integer): TW0074A368_2;
  procedure sub_0074A368(A: TW0074A368_1);
end;
TW0074A368_1 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0074A2B8(P0: Integer): Integer;
end;
TW0074A368_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TC00748EFC = class(TW0074A368_1) end;
implementation
procedure TV0074A368.dep_00425C8C(P0: TObject);
begin end;
function TV0074A368.dep_00425DDC: Integer;
begin Result := 0; end;
procedure TV0074A368.dep_0074A3D0;
begin end;
function TV0074A368.dep_00425DE4(P0: Integer): TW0074A368_2;
begin Result := nil; end;
function TW0074A368_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TW0074A368_1.dep_0074A2B8(P0: Integer): Integer;
begin Result := 0; end;
procedure TW0074A368_2.V0;
begin end;
procedure TW0074A368_2.V1;
begin end;
procedure TW0074A368_2.V2(P0: Integer);
begin end;
procedure TV0074A368.sub_0074A368(A: TW0074A368_1);
var L0: Integer; I1: Integer;
begin
  dep_00425C8C(A);
  if not (A is TC00748EFC) then Exit;
  L0 := A.dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if I1 = dep_00425DDC then begin
dep_0074A3D0;
end;
dep_00425DE4(I1).V2(A.dep_0074A2B8(I1));
end;
end;
end.
