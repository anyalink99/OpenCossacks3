unit GB00705CA0;
interface
type
TV00705CA0 = class;
TW00705CA0_1 = class;
TW00705CA0_2 = class;
TW00705CA0_3 = class;
TV00705CA0 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: TW00705CA0_1;
  FAC: TW00705CA0_3;
  procedure dep_00705C50;
  function sub_00705CA0: Integer;
end;
TW00705CA0_1 = class(TObject)
  function dep_00863AA0(P0: Integer): Integer;
  function dep_00863B8C: TW00705CA0_2;
end;
TW00705CA0_2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
end;
TW00705CA0_3 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Byte;
end;
function dep_00863B54(P0: TObject): Integer;
implementation
procedure TV00705CA0.dep_00705C50;
begin end;
function TW00705CA0_1.dep_00863AA0(P0: Integer): Integer;
begin Result := 0; end;
function TW00705CA0_1.dep_00863B8C: TW00705CA0_2;
begin Result := nil; end;
function dep_00863B54(P0: TObject): Integer;
begin Result := 0; end;
function TV00705CA0.sub_00705CA0: Integer;
var L0: TW00705CA0_1; L1: TW00705CA0_2;
begin
  if FAC = nil then begin
L0 := FA8;
if L0 = nil then begin
dep_00705C50;
end else begin
if dep_00863B54(L0) > 0 then begin
FAC := TW00705CA0_3(FA8.dep_00863AA0(0));
end else begin
L1 := FA8.dep_00863B8C;
FAC := TW00705CA0_3(L1);
L1.F8 := '';
FAC.F18 := 0;
end;
end;
end;
  Result := Integer(FAC);
end;
end.
