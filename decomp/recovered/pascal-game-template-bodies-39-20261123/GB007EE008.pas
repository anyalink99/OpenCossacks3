unit GB007EE008;
interface
type
TV007EE008 = class;
TW007EE008_1 = class;
TW007EE008_2 = class;
TV007EE008 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: Byte;
  Pad1: array[0..58] of Byte;
  FA0: TW007EE008_1;
  Pad2: array[0..3] of Byte;
  FA8: Integer;
  function sub_007EE008: Boolean;
end;
TW007EE008_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_004C49A8(P0: Integer): TW007EE008_2;
end;
TW007EE008_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
implementation
function TW007EE008_1.dep_004C49A8(P0: Integer): TW007EE008_2;
begin Result := nil; end;
function TV007EE008.sub_007EE008: Boolean;
begin
  if (F64 = 0) or (FA8 < 0) or (FA0.FC <= FA8) or (FA0.dep_004C49A8(FA8).FC < 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
