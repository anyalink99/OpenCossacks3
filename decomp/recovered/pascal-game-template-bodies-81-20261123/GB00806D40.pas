unit GB00806D40;
interface
type
TE = class(TObject) public
  F4: AnsiString;
end;
TS = class(TObject) public
  F4, F8, FC: Integer;
  function dep_00806CFC(I: Integer): TE;
  function sub_00806D40(S: AnsiString): TE;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TS.dep_00806CFC(I: Integer): TE; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TS.sub_00806D40(S: AnsiString): TE;
var I: Integer;
begin
  for I := 0 to FC - 1 do
    if dep_0040BE30(dep_00806CFC(I).F4, S) then begin
      Result := dep_00806CFC(I);
      Exit;
    end;
  Result := nil;
end;
end.
