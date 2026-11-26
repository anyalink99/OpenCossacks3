unit GB006E63F0;
interface
type
TG = class(TObject)
  procedure dep_005E2470(B: Integer; N: Integer);
end;
TOb = class(TObject)
  function dep_00705FB8(A: Integer): TG;
end;
function dep_00705944: TOb;
type TGR = record F: array[0..3] of Integer; end;
function dep_00895358(const G: TGR; N: Integer; const S: AnsiString; X: Integer): Integer;
var dep_008FCB94: ^TGR;
procedure sub_006E63F0(A: Integer; B: Integer; const C: AnsiString); stdcall;
implementation
procedure TG.dep_005E2470(B: Integer; N: Integer); begin end;
function TOb.dep_00705FB8(A: Integer): TG; begin Result := nil; end;
function dep_00705944: TOb; begin Result := nil; end;
function dep_00895358(const G: TGR; N: Integer; const S: AnsiString; X: Integer): Integer; begin Result := 0; end;
procedure sub_006E63F0(A: Integer; B: Integer; const C: AnsiString); stdcall;
var N: Integer; O: TG;
begin
  N := dep_00895358(dep_008FCB94^, 7, C, 0);
  O := dep_00705944.dep_00705FB8(A);
  if O <> nil then O.dep_005E2470(B, N);
end;
end.
