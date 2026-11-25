unit GB00863EB8;
interface
type
TA = class(TObject) procedure dep_00865708(X: TA); end;
TB = class(TObject) procedure dep_008661B0(X: TB); end;
TV00863EB8 = class(TObject)
  F4: TV00863EB8;
  F8: Pointer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: TA;
  F1C: TB;
  F20: AnsiString;
  F24: Integer;
  F28: Byte;
  procedure dep_008628BC;
  function dep_00863B54: Integer;
  function dep_00863AA0(I: Integer): TObject;
  procedure dep_00863B5C(X: TObject);
  function dep_00863B2C: AnsiString;
  procedure dep_00863A38(const S: AnsiString);
  procedure dep_00863A54(N: Integer);
  procedure dep_0086459C;
  procedure dep_0086457C;
  procedure sub_00863EB8(Source: TV00863EB8);
end;
implementation
procedure TA.dep_00865708(X: TA); begin end;
procedure TB.dep_008661B0(X: TB); begin end;
procedure TV00863EB8.dep_008628BC; begin end;
function TV00863EB8.dep_00863B54: Integer; begin Result := 0; end;
function TV00863EB8.dep_00863AA0(I: Integer): TObject; begin Result := nil; end;
procedure TV00863EB8.dep_00863B5C(X: TObject); begin end;
function TV00863EB8.dep_00863B2C: AnsiString; begin end;
procedure TV00863EB8.dep_00863A38(const S: AnsiString); begin end;
procedure TV00863EB8.dep_00863A54(N: Integer); begin end;
procedure TV00863EB8.dep_0086459C; begin end;
procedure TV00863EB8.dep_0086457C; begin end;
procedure TV00863EB8.sub_00863EB8(Source: TV00863EB8);
var I: Integer;
begin
  if Source <> nil then
  begin
    dep_008628BC;
    F10 := Source.F10;
    F28 := Source.F28;
    for I := 0 to Source.dep_00863B54 - 1 do
      dep_00863B5C(Source.dep_00863AA0(I));
    F18.dep_00865708(Source.F18);
    F20 := Source.F20;
    if Source.F8 <> nil then
      dep_00863A38(Source.dep_00863B2C)
    else
      dep_00863A54(-1);
    if Source.F4 = nil then
      F4 := Source
    else
      F4 := Source.F4;
    if Source.F1C = nil then
      dep_0086459C
    else
    begin
      dep_0086457C;
      F1C.dep_008661B0(Source.F1C);
    end;
  end;
end;
end.
