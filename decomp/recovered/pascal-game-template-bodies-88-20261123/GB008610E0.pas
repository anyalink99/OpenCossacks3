unit GB008610E0;
interface
type
TI = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: Boolean;
end;
TD0085FE24 = class(TI) constructor dep_0085FE24(AOwner: TObject); end;
TD0085FE24C = class of TD0085FE24;
TL = class(TObject)
  function dep_00424BA4(O: TObject): Integer;
end;
TX = class(TObject)
  Pad: array[0..$30-4-1] of Byte;
  F30: TL;
  function dep_0086122C: Integer;
  function sub_008610E0: TI;
end;
var dep_0085F914: TD0085FE24C;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
implementation
constructor TD0085FE24.dep_0085FE24(AOwner: TObject); begin end;
function TL.dep_00424BA4(O: TObject): Integer; begin Result := 0; end;
function TX.dep_0086122C: Integer; begin Result := 0; end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin end;
function TX.sub_008610E0: TI;

begin
  Result := dep_0085F914.dep_0085FE24(Self);
  Result.F10 := True;
  F30.dep_00424BA4(Result);
  Result.F8 := dep_0040DDF8('Trigger%d', [dep_0086122C - 1]);

end;
end.
