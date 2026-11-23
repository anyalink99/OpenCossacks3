unit GB00753890;
interface
type
TV00753890 = class;
TW00753890_1 = class;
TV00753890 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..223] of Byte;
  FF0: TW00753890_1;
  FF4: AnsiString;
  procedure sub_00753890(const A: AnsiString; B: Integer);
end;
TW00753890_1 = class(TObject)
  procedure dep_005A6994(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; P1: Integer; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW00753890_1.dep_005A6994(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; P1: Integer; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00753890.sub_00753890(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  dep_0040570C(L8, FC, A);
  FF0.dep_005A6994(L8);
  FF4 := A;
end;
end.
