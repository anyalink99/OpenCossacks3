unit GB005FF3E4;
interface
type
TW005FF3E4_0 = class;
TW005FF3E4_1 = class;
TW005FF3E4_0 = class(TObject)
  function dep_00710280: Integer;
end;
TW005FF3E4_1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW005FF3E4_0;
end;
function dep_00705944: TW005FF3E4_1;
procedure dep_007A60B8(P0: Integer; P1: Byte);
procedure sub_005FF3E4(S0: Byte); stdcall;
implementation
function TW005FF3E4_0.dep_00710280: Integer;
begin Result := 0; end;
function dep_00705944: TW005FF3E4_1;
begin Result := nil; end;
procedure dep_007A60B8(P0: Integer; P1: Byte);
begin end;
procedure sub_005FF3E4(S0: Byte); stdcall;
begin
  dep_007A60B8(dep_00705944.F4C.dep_00710280, S0);
end;
end.
