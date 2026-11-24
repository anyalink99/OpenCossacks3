unit GB006172E8;
interface
type
TV006172E8 = class;
TW006172E8_1 = class;
TV006172E8 = class(TObject)
  procedure dep_00617E74;
  function dep_00617E38: Integer;
  procedure sub_006172E8(A: TW006172E8_1);
end;
TW006172E8_1 = class(TObject)
  function dep_0042A020: Integer;
end;
procedure dep_00615FB0(P0: Integer; P1: TObject);
implementation
procedure TV006172E8.dep_00617E74;
begin end;
function TV006172E8.dep_00617E38: Integer;
begin Result := 0; end;
function TW006172E8_1.dep_0042A020: Integer;
begin Result := 0; end;
procedure dep_00615FB0(P0: Integer; P1: TObject);
begin end;
procedure TV006172E8.sub_006172E8(A: TW006172E8_1);
var L0: Integer; I1: Integer;
begin
  dep_00617E74;
  L0 := A.dep_0042A020;
  for I1 := 0 to (L0 - 1) do begin
dep_00615FB0(dep_00617E38, A);
end;
end;
end.
