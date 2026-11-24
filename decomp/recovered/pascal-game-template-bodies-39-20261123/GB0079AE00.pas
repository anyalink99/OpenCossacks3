unit GB0079AE00;
interface
type
TV0079AE00 = class;
TW0079AE00_1 = class;
TV0079AE00 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Byte;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure sub_0079AE00(A: TW0079AE00_1);
end;
TW0079AE00_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Byte;
  function dep_0079AF6C: Integer;
  function dep_0079AF38(P0: Integer): Integer;
end;
implementation
procedure TV0079AE00.V0;
begin end;
procedure TV0079AE00.V1;
begin end;
procedure TV0079AE00.V2(P0: Integer);
begin end;
procedure TV0079AE00.V3;
begin end;
procedure TV0079AE00.V4;
begin end;
procedure TV0079AE00.V5;
begin end;
function TW0079AE00_1.dep_0079AF6C: Integer;
begin Result := 0; end;
function TW0079AE00_1.dep_0079AF38(P0: Integer): Integer;
begin Result := 0; end;
procedure TV0079AE00.sub_0079AE00(A: TW0079AE00_1);
var L0: Integer; I1: Integer;
begin
  V5;
  L0 := A.dep_0079AF6C;
  for I1 := 0 to (L0 - 1) do begin
V2(A.dep_0079AF38(I1));
end;
  F8 := A.F8;
end;
end.
