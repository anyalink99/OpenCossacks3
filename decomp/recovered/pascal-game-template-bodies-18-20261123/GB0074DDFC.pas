unit GB0074DDFC;
interface
type
TV0074DDFC = class;
TW0074DDFC_1 = class;
TV0074DDFC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..55] of Byte;
  F48: TW0074DDFC_1;
  F4C: AnsiString;
  procedure sub_0074DDFC(const A: AnsiString; B: Integer);
end;
TW0074DDFC_1 = class(TObject)
  procedure dep_0082E948(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; P1: Integer; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW0074DDFC_1.dep_0082E948(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; P1: Integer; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0074DDFC.sub_0074DDFC(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  dep_0040570C(L8, FC, A);
  F48.dep_0082E948(L8);
  F4C := A;
end;
end.
