unit GB007A4BD0;
interface
type
TW007A4BD0_0 = class;
TV007A4BD0 = class;
TW007A4BD0_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
end;
TV007A4BD0 = class(TObject)
  function dep_007A4B94: TW007A4BD0_0;
  procedure sub_007A4BD0(var A: AnsiString);
end;
implementation
function TV007A4BD0.dep_007A4B94: TW007A4BD0_0;
begin Result := nil; end;
procedure TV007A4BD0.sub_007A4BD0(var A: AnsiString);
begin
  if Pointer(dep_007A4B94) <> nil then begin
A := dep_007A4B94.FC;
Exit;
end;
  A := '';
end;
end.
