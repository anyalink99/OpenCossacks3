unit GB006173B8;
interface
type
TW006173B8_0 = class;
TV006173B8 = class;
TW006173B8_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  function dep_00617E80: Integer;
  function dep_00617E14(P0: Integer): Integer;
end;
TV006173B8 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_00617E74;
  function dep_00617E38: Integer;
  procedure sub_006173B8(A: TW006173B8_0);
end;
procedure dep_0061625C(P0: Integer; P1: Integer);
implementation
function TW006173B8_0.dep_00617E80: Integer;
begin Result := 0; end;
function TW006173B8_0.dep_00617E14(P0: Integer): Integer;
begin Result := 0; end;
procedure TV006173B8.dep_00617E74;
begin end;
function TV006173B8.dep_00617E38: Integer;
begin Result := 0; end;
procedure dep_0061625C(P0: Integer; P1: Integer);
begin end;
procedure TV006173B8.sub_006173B8(A: TW006173B8_0);
var L0: Integer; I1: Integer;
begin
  if A = nil then Exit;
  F8 := A.F8;
  dep_00617E74;
  L0 := A.dep_00617E80;
  for I1 := 0 to (L0 - 1) do begin
dep_0061625C(dep_00617E38, A.dep_00617E14(I1));
end;
end;
end.
