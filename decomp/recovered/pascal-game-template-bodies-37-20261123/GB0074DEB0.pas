unit GB0074DEB0;
interface
type
TV0074DEB0 = class;
TW0074DEB0_1 = class;
TV0074DEB0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..63] of Byte;
  F50: TW0074DEB0_1;
  F54: AnsiString;
  function dep_0075380C: Integer;
  procedure sub_0074DEB0(const A: AnsiString; B: Integer);
end;
TW0074DEB0_1 = class(TObject)
  procedure dep_0057734C(const P0: AnsiString);
  function dep_00576F90: Integer;
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
procedure dep_00739268(P0: Integer; P1: Integer);
implementation
function TV0074DEB0.dep_0075380C: Integer;
begin Result := 0; end;
procedure TW0074DEB0_1.dep_0057734C(const P0: AnsiString);
begin end;
function TW0074DEB0_1.dep_00576F90: Integer;
begin Result := 0; end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure dep_00739268(P0: Integer; P1: Integer);
begin end;
procedure TV0074DEB0.sub_0074DEB0(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  dep_0040570C(L8, FC, A);
  F50.dep_0057734C(L8);
  F54 := A;
  if dep_0075380C = 0 then Exit;
  dep_00739268(dep_0075380C, F50.dep_00576F90);
end;
end.
