unit GB007A8DE8;
interface
type
TV007A8DE8 = class;
TW007A8DE8_1 = class;
TV007A8DE8 = class(TObject)
  Pad0: array[0..471] of Byte;
  F1DC: TW007A8DE8_1;
  Pad1: array[0..3] of Byte;
  F1E4: AnsiString;
  F1E8: AnsiString;
  function dep_007A8E94: Integer;
  procedure sub_007A8DE8(A: Integer; B: Integer);
end;
TW007A8DE8_1 = class(TObject)

end;
TC007C3160 = class(TW007A8DE8_1) end;
function dep_007C7E58(P0: Integer): AnsiString;
function dep_007C7D48(P0: Integer): AnsiString;
implementation
function TV007A8DE8.dep_007A8E94: Integer;
begin Result := 0; end;
function dep_007C7E58(P0: Integer): AnsiString;
begin Result := ''; end;
function dep_007C7D48(P0: Integer): AnsiString;
begin Result := ''; end;
procedure TV007A8DE8.sub_007A8DE8(A: Integer; B: Integer);
begin
  F1DC := TW007A8DE8_1(A);
  F1E8 := '';
  F1E4 := '';
  if not (F1DC is TC007C3160) then Exit;
  F1E8 := dep_007C7E58(dep_007A8E94);
  F1E4 := dep_007C7D48(dep_007A8E94);
end;
end.
