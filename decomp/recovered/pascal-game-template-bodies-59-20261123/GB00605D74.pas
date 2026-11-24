unit GB00605D74;
interface
type
TW00605D74_0 = class;
TV00605D74 = class;
TW00605D74_2 = class;
TW00605D74_3 = class;
TW00605D74_4 = class;
TW00605D74_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00605D74_3;
  F10: Boolean;
  function dep_00605D68: Integer;
end;
TV00605D74 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00605D74_4;
  F10: Boolean;
  procedure dep_00605B08;
  procedure dep_00605B94;
  procedure sub_00605D74(A: TW00605D74_0);
end;
TW00605D74_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: TObject); virtual;
end;
TW00605D74_3 = class(TObject)
  function dep_0060590C(P0: Integer): TW00605D74_2;
end;
TW00605D74_4 = class(TObject)
  function dep_0060590C(P0: Integer): TW00605D74_2;
end;
TC0060460C = class(TW00605D74_0) end;
implementation
function TW00605D74_0.dep_00605D68: Integer;
begin Result := 0; end;
procedure TV00605D74.dep_00605B08;
begin end;
procedure TV00605D74.dep_00605B94;
begin end;
procedure TW00605D74_2.V0;
begin end;
procedure TW00605D74_2.V1;
begin end;
procedure TW00605D74_2.V2(P0: TObject);
begin end;
function TW00605D74_3.dep_0060590C(P0: Integer): TW00605D74_2;
begin Result := nil; end;
function TW00605D74_4.dep_0060590C(P0: Integer): TW00605D74_2;
begin Result := nil; end;
procedure TV00605D74.sub_00605D74(A: TW00605D74_0);
var L0: Integer; I1: Integer;
begin
  if not (A is TC0060460C) then Exit;
  dep_00605B08;
  L0 := A.dep_00605D68;
  for I1 := 0 to (L0 - 1) do begin
dep_00605B94;
FC.dep_0060590C(I1).V2(A.FC.dep_0060590C(I1));
end;
  F10 := A.F10;
end;
end.
