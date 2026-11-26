unit GB0087136C;
interface
type
TOw = class(TObject)
  function dep_00425DDC: Integer;
end;
TD008707F0 = class(TObject) constructor dep_008707F0(A: TObject); end;
TD008707F0C = class of TD008707F0;
TP0087136C = class(TObject)
  constructor Create(AOwner: TOw);
end;
TV0087136C = class(TP0087136C)
  F4: Integer;
  F8: Integer;
  FC: AnsiString;
  F10: AnsiString;
  F14: TD008707F0;
  F18: Boolean;
  constructor Create(AOwner: TOw);
end;
var dep_008702A4: TD008707F0C;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
implementation
function TOw.dep_00425DDC: Integer; begin Result := 0; end;
constructor TD008707F0.dep_008707F0(A: TObject); begin end;
constructor TP0087136C.Create(AOwner: TOw); begin end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin end;
constructor TV0087136C.Create(AOwner: TOw);
begin
  inherited Create(AOwner);
  FC := dep_0040DDF8('MaterialLibraryInterface%d', [AOwner.dep_00425DDC]);
  F10 := '';
  F14 := dep_008702A4.dep_008707F0(nil);
  F18 := False;
end;
end.
