unit GB00567AC4;
interface
type
TV00567AC4 = class;
TW00567AC4_1 = class;
TV00567AC4 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
  function dep_00567AB4: Boolean;
  procedure dep_00567DB0;
  procedure sub_00567AC4(const A: AnsiString);
end;
TW00567AC4_1 = class(TObject)

end;
function dep_0040BE30(const P0: AnsiString; const P1: AnsiString): Boolean;
implementation
function TV00567AC4.dep_00567AB4: Boolean;
begin Result := False; end;
procedure TV00567AC4.dep_00567DB0;
begin end;
function dep_0040BE30(const P0: AnsiString; const P1: AnsiString): Boolean;
begin Result := False; end;
procedure TV00567AC4.sub_00567AC4(const A: AnsiString);
begin
  if dep_0040BE30(F10, A) then Exit;
  F10 := A;
  if not dep_00567AB4 then Exit;
  dep_00567DB0;
end;
end.
