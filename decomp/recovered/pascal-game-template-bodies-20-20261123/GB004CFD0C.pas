unit GB004CFD0C;
interface
type
TV004CFD0C = class;
TW004CFD0C_1 = class;
TV004CFD0C = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW004CFD0C_1;
  procedure sub_004CFD0C;
end;
TW004CFD0C_1 = class(TObject)
  procedure dep_0089E030(P0: Integer; P1: Integer);
end;
function dep_0089DF38(P0: TObject): Integer;
implementation
procedure TW004CFD0C_1.dep_0089E030(P0: Integer; P1: Integer);
begin end;
function dep_0089DF38(P0: TObject): Integer;
begin Result := 0; end;
procedure TV004CFD0C.sub_004CFD0C;
var T0: TW004CFD0C_1; T1: Integer;
begin
  T0 := F44;
  T1 := dep_0089DF38(T0);
  if T1 < 0 then Exit;
  F44.dep_0089E030(T1, 0);
end;
end.
