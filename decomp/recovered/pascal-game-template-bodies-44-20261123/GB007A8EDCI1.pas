unit GB007A8EDCI1;
interface
type
TV007A8EDC = class;
TW007A8EDC_1 = class;
TW007A8EDC_2 = class;
TW007A8EDC_3 = class;
TW007A8EDC_4 = class;
TW007A8EDC_5 = class;
TV007A8EDC = class(TObject)
  Pad0: array[0..227] of Byte;
  FE8: TW007A8EDC_1;
  Pad1: array[0..247] of Byte;
  F1E4: AnsiString;
  F1E8: AnsiString;
  procedure dep_007A8DE8(P0: Integer);
  function dep_007A8E94: TW007A8EDC_5;
  procedure sub_007A8EDC(A: Integer; B: Integer);
end;
TW007A8EDC_1 = class(TObject)
  Pad0: array[0..263] of Byte;
  F10C: TW007A8EDC_2;
end;
TW007A8EDC_2 = class(TObject)
  Pad0: array[0..91] of Byte;
  F60: TW007A8EDC_4;
end;
TW007A8EDC_3 = class(TObject)

end;
TW007A8EDC_4 = class(TObject)
  function dep_0078F90C(P0: Integer): Integer;
end;
TW007A8EDC_5 = class(TObject)

end;
TC0070EF78 = class(TW007A8EDC_2) end;
TC007C3160 = class(TW007A8EDC_5) end;
function dep_0078E3F4(P0: TObject; P1: Integer): Integer;
function dep_007C7D48(P0: TObject): AnsiString;
function dep_007C7E58(P0: TObject): AnsiString;
implementation
procedure TV007A8EDC.dep_007A8DE8(P0: Integer);
begin end;
function TV007A8EDC.dep_007A8E94: TW007A8EDC_5;
begin Result := nil; end;
function TW007A8EDC_4.dep_0078F90C(P0: Integer): Integer;
begin Result := 0; end;
function dep_0078E3F4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
function dep_007C7D48(P0: TObject): AnsiString;
begin Result := ''; end;
function dep_007C7E58(P0: TObject): AnsiString;
begin Result := ''; end;
procedure TV007A8EDC.sub_007A8EDC(A: Integer; B: Integer);
var L0: TW007A8EDC_1; L2: TW007A8EDC_3;
begin
  F1E4 := '';
  F1E8 := '';
  L0 := FE8;
  if L0 = nil then Exit;
  if not ((L0.F10C) is TC0070EF78) then Exit;
  L2 := TW007A8EDC_3((L0.F10C).F60.dep_0078F90C(A));
  if L2 = nil then Exit;
  dep_007A8DE8(dep_0078E3F4(L2, B));
  if not (dep_007A8E94 is TC007C3160) then Exit;
  F1E4 := dep_007C7D48(dep_007A8E94);
  F1E8 := dep_007C7E58(dep_007A8E94);
end;
end.
