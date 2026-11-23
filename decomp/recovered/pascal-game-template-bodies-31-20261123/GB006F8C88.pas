unit GB006F8C88;
{$G+}
interface
uses GC006F8C88;
type
TW006F8C88_0 = class;
TW006F8C88_1 = class;
TW006F8C88_0 = class(TObject)

end;
TW006F8C88_1 = class(TObject)
  Pad0: array[0..107] of Byte;
  F70: Integer;
end;
var dep_0090512C: TW006F8C88_0;
function dep_006F415C: Boolean;
procedure dep_00703CFC(P0: TObject; P1: Integer);
procedure sub_006F8C88(S0: Byte); stdcall;
implementation
var
  dep_008FA508: TW006F8C88_1 absolute GC006F8C88.dep_008FA508;
function dep_006F415C: Boolean;
begin Result := False; end;
procedure dep_00703CFC(P0: TObject; P1: Integer);
begin end;
procedure sub_006F8C88(S0: Byte); stdcall;
begin
  if not dep_006F415C then Exit;
  if Pointer(dep_0090512C) = nil then Exit;
  if S0 <> 0 then begin
dep_00703CFC(dep_0090512C, dep_008FA508.F70);
end else begin
dep_00703CFC(dep_0090512C, 0);
end;
end;
end.
