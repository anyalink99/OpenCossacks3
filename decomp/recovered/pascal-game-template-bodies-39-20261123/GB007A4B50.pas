unit GB007A4B50;
interface
type
TW007A4B50_0 = class;
TV007A4B50 = class;
TW007A4B50_0 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Byte;
end;
TV007A4B50 = class(TObject)
  function dep_007A4B94: TW007A4B50_0;
  procedure sub_007A4B50;
end;
procedure dep_007A4A88(P0: TObject);
procedure dep_007A4A6C(P0: TObject);
implementation
function TV007A4B50.dep_007A4B94: TW007A4B50_0;
begin Result := nil; end;
procedure dep_007A4A88(P0: TObject);
begin end;
procedure dep_007A4A6C(P0: TObject);
begin end;
procedure TV007A4B50.sub_007A4B50;
begin
  if Pointer(dep_007A4B94) = nil then Exit;
  if dep_007A4B94.F20 = 2 then begin
dep_007A4A88(dep_007A4B94);
end else begin
if dep_007A4B94.F20 <> 1 then Exit;
dep_007A4A6C(dep_007A4B94);
end;
end;
end.
