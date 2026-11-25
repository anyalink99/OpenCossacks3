unit GB00882C50;
{$G+}
interface
uses GC00882C50;
type
TP00882C50 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TD004EED98 = class(TObject) constructor dep_004EED98(A: TObject); end; TD004EED98C = class of TD004EED98;
TD0088443C = class(TObject) constructor dep_0088443C; procedure dep_00884538; end; TD0088443CC = class of TD0088443C;
TD0089DD0C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Byte;
  constructor dep_0089DD0C;
  procedure dep_0089E0C8(N: Integer);
end;
TD0089DD0CC = class of TD0089DD0C;
TV00882C50 = class(TP00882C50)
  Pad0: array[0..$44-5] of Byte;
  F44: TD0089DD0C;
  F48: TD0089DD0C;
  F4C: TD0089DD0C;
  F50: TD0089DD0C;
  Pad1: array[0..$68-$54-1] of Byte;
  F68: TD004EED98;
  F6C: Single;
  F70: Single;
  F74: Single;
  F78: Integer;
  F7C: Single;
  F80: TVec3;
  F8C: TVec3;
  F98: Single;
  F9C: Boolean;
  F9D: Boolean;
  F9E: Boolean;
  F9F: Boolean;
  FA0: Boolean;
  FA1: Boolean;
  Pad2: array[0..$E4-$A2-1] of Byte;
  FE4: TD0088443C;
  FE8: Integer;
  FEC: Integer;
  FF0: AnsiString;
  constructor Create(AOwner: TObject);
end;
var dep_004E8A78: TD004EED98C; dep_00881648: TD0088443CC; dep_0089D1DC: TD0089DD0CC;
implementation
constructor TP00882C50.Create(AOwner: TObject); begin end;
constructor TD004EED98.dep_004EED98(A: TObject); begin end;
constructor TD0088443C.dep_0088443C; begin end;
procedure TD0088443C.dep_00884538; begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
procedure TD0089DD0C.dep_0089E0C8(N: Integer); begin end;
constructor TV00882C50.Create(AOwner: TObject);
var L: TD0089DD0C;
begin
  inherited Create(AOwner);
  F68 := dep_004E8A78.dep_004EED98(nil);
  FE4 := dep_00881648.dep_0088443C;
  with FE4 do dep_00884538;
  F44 := dep_0089D1DC.dep_0089DD0C;
  F44.F18 := 0;
  with F44 do dep_0089E0C8($100);
  F48 := dep_0089D1DC.dep_0089DD0C;
  F4C := dep_0089D1DC.dep_0089DD0C;
  F50 := dep_0089D1DC.dep_0089DD0C;
  F50.F18 := 0;
  F78 := 20;
  F7C := 1.0;
  F6C := 0;
  F74 := 0;
  F70 := 1.0;
  F80 := dep_008F4A98;
  F8C := dep_008F4A74;
  F98 := 0;
  F9D := False;
  F9F := False;
  FA0 := False;
  FA1 := False;
  F9C := False;
  FF0 := '';
end;
end.
