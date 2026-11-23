unit GB006151E4;
{$G+}
interface
uses GC006151E4;
type
TW006151E4_0 = class;
TW006151E4_1 = class;
TV006151E4 = class;
TW006151E4_3 = class;
TW006151E4_0 = class(TObject)

end;
TW006151E4_1 = class(TObject)
  function dep_00425A7C: Integer;
end;
TV006151E4 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  function dep_006150DC: TW006151E4_3;
  procedure sub_006151E4(A: TW006151E4_1);
end;
TW006151E4_3 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: Integer;
end;
procedure dep_00710248(P0: TObject);
implementation
var
  dep_008FA508: TW006151E4_0 absolute GC006151E4.dep_008FA508;
function TW006151E4_1.dep_00425A7C: Integer;
begin Result := 0; end;
function TV006151E4.dep_006150DC: TW006151E4_3;
begin Result := nil; end;
procedure dep_00710248(P0: TObject);
begin end;
procedure TV006151E4.sub_006151E4(A: TW006151E4_1);
var T0: TW006151E4_3;
begin
  dep_00710248(dep_008FA508);
  if A = nil then Exit;
  F14 := A.dep_00425A7C;
  T0 := dep_006150DC;
  if T0 = nil then Exit;
  T0.F38 := F14;
end;
end.
