unit GB0060500C;
interface
type TD006047A8 = class(TObject) constructor dep_006047A8(P0: Integer); end; TD006047A8C = class of TD006047A8;
type
TV0060500C = class;
TW0060500C_1 = class;
TW0060500C_2 = class;
TV0060500C = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0060500C_1;
  Pad1: array[0..23] of Byte;
  F30: TW0060500C_2;
  F34: Boolean;
  Pad2: array[0..34] of Byte;
  F58: Integer;
  procedure sub_0060500C(A: Integer);
end;
TW0060500C_1 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00604B34(P0: Integer): Integer;
end;
TW0060500C_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
var dep_006040E8: TD006047A8C;
implementation
constructor TD006047A8.dep_006047A8(P0: Integer);
begin end;
function TW0060500C_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TW0060500C_1.dep_00604B34(P0: Integer): Integer;
begin Result := 0; end;
procedure TW0060500C_2.V0;
begin end;
procedure TW0060500C_2.V1;
begin end;
procedure TW0060500C_2.V2(P0: Integer);
begin end;
procedure TV0060500C.sub_0060500C(A: Integer);
begin
  if F14.dep_00425DDC = 0 then begin
F58 := -1;
Exit;
end;
  if F34 then Exit;
  if A > (F14.dep_00425DDC - 1) then Exit;
  if A < 0 then Exit;
  F58 := A;
  if F30 = nil then begin
F30 := TW0060500C_2(dep_006040E8.dep_006047A8(0));
end;
  F30.V2(F14.dep_00604B34(F58));
end;
end.
