unit GB005D1C08;
{$G+}
interface
uses GC005D1C08;
type
TQ = class(TObject)
  Pad0: array[0..$120-5] of Byte;
  F120: Byte;
end;
TP = class(TObject)
  F4: TQ;
end;
TX = class(TObject)
  Pad0: array[0..$78-5] of Byte;
  F78: Integer;
  function dep_005D3094: Boolean;
  function sub_005D1C08(P: TP): Boolean;
end;
procedure dep_004AFBC4(A: Integer; var B: Integer); stdcall;
function dep_004B004C: Byte;
implementation
function dep_004B004C: Byte; begin Result := 0; end;
function TX.dep_005D3094: Boolean; begin Result := False; end;
procedure dep_004AFBC4(A: Integer; var B: Integer); stdcall; begin end;
function TX.sub_005D1C08(P: TP): Boolean;
begin
  if F78 = -1 then dep_004AFBC4($8D57, F78);
  Result := (F78 >= 2) and dep_005D3094 and (P.F4.F120 > 1) and (dep_004B004C <> 1) and (dep_00902DDC <= $20012);
end;
end.
