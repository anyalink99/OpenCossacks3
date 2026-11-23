unit GB00729F18;
interface
type
TW00729F18_0 = class;
TV00729F18 = class;
TW00729F18_2 = class;
TW00729F18_0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
  function dep_00896A8C(const P0: AnsiString; P1: Integer): Integer;
  function dep_008959F8(const P0: AnsiString): Integer;
end;
TV00729F18 = class(TObject)
  F4: AnsiString;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: TW00729F18_2;
  procedure sub_00729F18(A: TW00729F18_0; B: Integer);
end;
TW00729F18_2 = class(TObject)
  procedure dep_00577814(P0: Integer);
end;
implementation
function TW00729F18_0.dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
begin Result := ''; end;
function TW00729F18_0.dep_00896A8C(const P0: AnsiString; P1: Integer): Integer;
begin Result := 0; end;
function TW00729F18_0.dep_008959F8(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TW00729F18_2.dep_00577814(P0: Integer);
begin end;
procedure TV00729F18.sub_00729F18(A: TW00729F18_0; B: Integer);
begin
  if A = nil then Exit;
  F4 := A.dep_00896BAC('Name', F4);
  F8 := A.dep_00896A8C('Red', F8);
  FC := A.dep_00896A8C('Green', FC);
  F10 := A.dep_00896A8C('Blue', F10);
  F14.dep_00577814(A.dep_008959F8('DonjonPatterns'));
end;
end.
