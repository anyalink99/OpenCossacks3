unit GB0074D698;
interface
type
TV0074D698 = class;
TW0074D698_1 = class;
TV0074D698 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..155] of Byte;
  FAC: TW0074D698_1;
  FB0: AnsiString;
  procedure sub_0074D698(const A: AnsiString; B: Integer);
end;
TW0074D698_1 = class(TObject)
  procedure dep_00775974(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW0074D698_1.dep_00775974(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0074D698.sub_0074D698(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  dep_0040570C(L8, FC, A);
  FAC.dep_00775974(L8);
  FB0 := A;
end;
end.
