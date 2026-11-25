//binds {"GB004EFDE0.TP004EFDE0.Create": 4348400}
unit GB004EFDE0;
{$G+}
interface
uses GC004EFDE0;
type
TP004EFDE0 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TNotify = procedure(Sender: TObject) of object;
TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
TW2 = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TNotify;
end;
TD004EED98 = class(TObject)
  constructor dep_004EED98(AOwner: TObject);
  function dep_004EF158: TW2;
end; TD004EED98C = class of TD004EED98;
TD00890888 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TNotify;
  constructor dep_00890888(AOwner: TObject; const R: TR004EFDE0; N: Integer);
end; TD00890888C = class of TD00890888;
TD004EEB74 = class(TObject) constructor dep_004EEB74(AOwner: TObject); end; TD004EEB74C = class of TD004EEB74;
TV004EFDE0 = class(TP004EFDE0)
  Pad0: array[0..$C-5] of Byte;
  F0C: TD00404544;
  F10: AnsiString;
  F14: Integer;
  F18: TD004EED98;
  F1C: TD00890888;
  F20: TD00890888;
  F24: Boolean;
  Pad1: array[0..$7C-$25-1] of Byte;
  F7C: Boolean;
  F80: TD004EEB74;
  class function dep_004F076C(const S: AnsiString): Integer;
  procedure dep_004F0A3C(Sender: TObject);
  procedure dep_004F0A34(Sender: TObject);
  constructor Create(AOwner: TObject);
end;
var dep_00422354: TD00404544C; dep_004E8A78: TD004EED98C; dep_00890314: TD00890888C; dep_004E85A8: TD004EEB74C;
function dep_004F0C3C(O: TObject; const S: AnsiString): AnsiString;
implementation
constructor TP004EFDE0.Create(AOwner: TObject);
begin end;
constructor TD00404544.dep_00404544; begin end;
constructor TD004EED98.dep_004EED98(AOwner: TObject); begin end;
function TD004EED98.dep_004EF158: TW2; begin Result := nil; end;
constructor TD00890888.dep_00890888(AOwner: TObject; const R: TR004EFDE0; N: Integer); begin end;
constructor TD004EEB74.dep_004EEB74(AOwner: TObject); begin end;
class function TV004EFDE0.dep_004F076C(const S: AnsiString): Integer; begin Result := 0; end;
procedure TV004EFDE0.dep_004F0A3C(Sender: TObject); begin end;
procedure TV004EFDE0.dep_004F0A34(Sender: TObject); begin end;
function dep_004F0C3C(O: TObject; const S: AnsiString): AnsiString; begin Result := ''; end;
constructor TV004EFDE0.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F0C := dep_00422354.dep_00404544;
  F10 := dep_004F0C3C(AOwner, 'LibMaterial');
  F14 := dep_004F076C(F10);
  F18 := dep_004E8A78.dep_004EED98(Self);
  F18.dep_004EF158.F48 := dep_004F0A3C;
  F1C := dep_00890314.dep_00890888(Self, dep_008F4B04, 2);
  F1C.F10 := dep_004F0A34;
  F20 := dep_00890314.dep_00890888(Self, dep_008F4AE4, 2);
  F20.F10 := dep_004F0A34;
  F24 := True;
  F80 := dep_004E85A8.dep_004EEB74(Self);
  F7C := False;
end;
end.
