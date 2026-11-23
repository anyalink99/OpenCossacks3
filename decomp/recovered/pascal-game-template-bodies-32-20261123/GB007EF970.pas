unit GB007EF970;
interface
type
TV007EF970 = class;
TW007EF970_1 = class;
TV007EF970 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW007EF970_1;
  Pad1: array[0..3] of Byte;
  FA8: Integer;
  function sub_007EF970: Integer;
end;
TW007EF970_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_004C49A8(P0: Integer): Integer;
end;
function dep_007ED758(P0: Integer): Integer;
implementation
function TW007EF970_1.dep_004C49A8(P0: Integer): Integer;
begin Result := 0; end;
function dep_007ED758(P0: Integer): Integer;
begin Result := 0; end;
function TV007EF970.sub_007EF970: Integer;
var L0: Integer;
begin
  L0 := FA8;
  if (L0 <> -1) and (L0 < FA0.FC) then begin
Result := dep_007ED758(FA0.dep_004C49A8(L0));
Exit;
end;
  Result := 0;
end;
end.
