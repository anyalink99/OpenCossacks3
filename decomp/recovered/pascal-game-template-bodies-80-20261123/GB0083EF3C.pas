//83EF3C 160 _Unit333.sub_0083EF3C TX.sub_0083EF3C
unit GB0083EF3C;
interface
type
TN = class(TObject)
  function dep_00895430(const S: AnsiString): TN;
end;
TV = class(TObject)
  procedure v00; virtual;
  procedure v04(N: TN); virtual;
end;
TX = class(TObject)
  function dep_008394E8(P: TN): Boolean;
  function dep_0083F088: Integer;
  function dep_0083F060(I: Integer): TV;
  function sub_0083EF3C(P: TN): Boolean;
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
function TN.dep_00895430(const S: AnsiString): TN; begin Result := nil; end;
procedure TV.v00; begin end;
procedure TV.v04(N: TN); begin end;
function TX.dep_008394E8(P: TN): Boolean; begin Result := False; end;
function TX.dep_0083F088: Integer; begin Result := 0; end;
function TX.dep_0083F060(I: Integer): TV; begin Result := nil; end;
function dep_0040C758(V: Integer): AnsiString; begin end;
function TX.sub_0083EF3C(P: TN): Boolean;
var N: TN; I: Integer;
begin
  Result := False;
  if dep_008394E8(P) then
  begin
    N := P.dep_00895430('Mesh');
    for I := 0 to dep_0083F088 - 1 do
      dep_0083F060(I).v04(N.dep_00895430(dep_0040C758(I)));
    Result := True;
  end;
end;
end.
