unit GB00617CDC;
interface
type
TV00617CDC = class;
TW00617CDC_1 = class;
TV00617CDC = class(TObject)
  procedure dep_00617E74;
  function dep_00617E38: Integer;
  function sub_00617CDC(A: TW00617CDC_1): Boolean;
end;
TW00617CDC_1 = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(P0: Integer): Integer;
end;
procedure dep_00616878(P0: Integer; P1: Integer);
implementation
procedure TV00617CDC.dep_00617E74;
begin end;
function TV00617CDC.dep_00617E38: Integer;
begin Result := 0; end;
function TW00617CDC_1.dep_008959B0: Integer;
begin Result := 0; end;
function TW00617CDC_1.dep_00895D5C(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00616878(P0: Integer; P1: Integer);
begin end;
function TV00617CDC.sub_00617CDC(A: TW00617CDC_1): Boolean;
var L0: Integer; I1: Integer; L2: Integer;
begin
  dep_00617E74;
  if A = nil then Exit;
  L0 := A.dep_008959B0;
  for I1 := 0 to (L0 - 1) do begin
L2 := A.dep_00895D5C(I1);
dep_00616878(dep_00617E38, L2);
end;
end;
end.
