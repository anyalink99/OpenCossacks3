unit GB005DEED8;
interface
type TD005DEC7C = class(TObject) constructor dep_005DEC7C; end; TD005DEC7CC = class of TD005DEC7C;
type
TW005DEED8_0 = class;
TW005DEED8_1 = class;
TW005DEED8_2 = class;
TV005DEED8 = class;
TW005DEED8_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
  F14: AnsiString;
end;
TW005DEED8_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW005DEED8_2;
  procedure dep_0089DD90(P0: TObject);
end;
TW005DEED8_2 = class(TObject)
  function dep_0040C758: AnsiString;
end;
TV005DEED8 = class(TObject)
  F4: TW005DEED8_1;
  function sub_005DEED8(A: Integer; B: Integer): Integer;
end;
var dep_005DE7E0: TD005DEC7CC;
implementation
constructor TD005DEC7C.dep_005DEC7C;
begin end;
procedure TW005DEED8_1.dep_0089DD90(P0: TObject);
begin end;
function TW005DEED8_2.dep_0040C758: AnsiString;
begin Result := ''; end;
function TV005DEED8.sub_005DEED8(A: Integer; B: Integer): Integer;
var L0: TW005DEED8_0;
begin
  L0 := TW005DEED8_0(dep_005DE7E0.dep_005DEC7C);
  L0.F14 := F4.FC.dep_0040C758;
  L0.F10 := '';
  F4.dep_0089DD90(L0);
  Result := Integer(L0);
end;
end.
