unit GB005DF068;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TV005DF068 = class;
TW005DF068_1 = class;
TV005DF068 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  procedure dep_005DF0C8(P0: Integer);
  procedure sub_005DF068(const A: AnsiString);
end;
TW005DF068_1 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
function dep_004C3618(const P0: AnsiString): Boolean;
procedure dep_008990CC(P0: TObject; const P1: AnsiString);
function dep_008990A4(P0: TObject; P1: Integer): Integer;
implementation
constructor TD008986C0.dep_008986C0;
begin end;
procedure TV005DF068.dep_005DF0C8(P0: Integer);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure dep_008990CC(P0: TObject; const P1: AnsiString);
begin end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure TV005DF068.sub_005DF068(const A: AnsiString);
var L0: TD008986C0;
begin
  if not dep_004C3618(A) then Exit;
  L0 := dep_00894E68.dep_008986C0;
  dep_008990CC(L0, A);
  if dep_008990A4(L0, 0) <> 0 then begin
dep_005DF0C8(dep_008990A4(L0, 0));
end;
  L0.Destroy;
  F8 := A;
end;
end.
