unit GB0060588C;
interface
type
TW0060588C_0 = class;
TW0060588C_1 = class;
TV0060588C = class;
TW0060588C_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TW0060588C_1 = class(TObject)
  function dep_00604B48: TW0060588C_0;
  function dep_00425DDC: Integer;
  function dep_00604B34(P0: Integer): Integer;
end;
TV0060588C = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0060588C_1;
  function sub_0060588C: Integer;
end;
implementation
procedure TW0060588C_0.V0;
begin end;
procedure TW0060588C_0.V1;
begin end;
procedure TW0060588C_0.V2(P0: Integer);
begin end;
function TW0060588C_1.dep_00604B48: TW0060588C_0;
begin Result := nil; end;
function TW0060588C_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TW0060588C_1.dep_00604B34(P0: Integer): Integer;
begin Result := 0; end;
function TV0060588C.sub_0060588C: Integer;
var L0: TW0060588C_0; L1: Integer;
begin
  L0 := F14.dep_00604B48;
  L1 := F14.dep_00425DDC;
  if L1 > 1 then begin
L0.V2(F14.dep_00604B34((L1 - 2)));
end;
  Result := Integer(L0);
end;
end.
