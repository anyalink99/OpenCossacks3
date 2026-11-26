unit GB00769BC8;
interface
type
{$A1}
TL = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
{$A8}
var dep_009051B4: TL;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_004044C4(O: TObject): ShortString;
function sub_00769BC8(Name: AnsiString): TObject;
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_004044C4(O: TObject): ShortString; begin end;
function sub_00769BC8(Name: AnsiString): TObject;
var I: Integer;
begin
  for I := 0 to dep_009051B4.FC - 1 do
  begin
    Result := dep_009051B4.dep_0089DF30(I);
    if dep_0040BE30(dep_004044C4(Result), Name) then Exit;
  end;
  Result := nil;
end;
end.
