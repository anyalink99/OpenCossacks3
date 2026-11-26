unit GB00847E88;
interface
type
TX = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3(I: Integer): AnsiString; virtual;
  function sub_00847E88(const S: AnsiString; AFrom, ATo: Integer): Integer;
end;
function dep_0040BD3C(const S: AnsiString): AnsiString;
function dep_0040C138(const S: AnsiString): AnsiString;
implementation
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
function TX.V3(I: Integer): AnsiString; begin end;
function dep_0040BD3C(const S: AnsiString): AnsiString; begin end;
function dep_0040C138(const S: AnsiString): AnsiString; begin end;
function TX.sub_00847E88(const S: AnsiString; AFrom, ATo: Integer): Integer;
var I: Integer;
begin
  Result := -1;
  for I := AFrom to ATo do
    if Pos(dep_0040BD3C(S), dep_0040C138(dep_0040BD3C(V3(I)))) = 1 then
    begin
      Result := I;
      Break;
    end;
end;
end.
