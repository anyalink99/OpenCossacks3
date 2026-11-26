unit GB005E1A8C;
interface
type
TQ = class(TObject) public
  F4: Integer; F8: AnsiString;
end;
TD005E0A78 = class(TQ) constructor dep_005E0A78(A: TObject); end;
TD005E0A78C = class of TD005E0A78;
TL = class(TObject) public
  F4, F8, FC: Integer;
  function dep_0089DF30(I: Integer): TQ;
  procedure dep_0089DD90(O: TObject);
end;
TS = class(TObject) public
  F4: TL;
  function sub_005E1A8C(const Name: AnsiString): TQ;
end;
var dep_005E05F8: TD005E0A78C;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
constructor TD005E0A78.dep_005E0A78(A: TObject); begin end;
function TL.dep_0089DF30(I: Integer): TQ; begin Result := nil; end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TS.sub_005E1A8C(const Name: AnsiString): TQ;
var I: Integer;
begin
  Result := nil;
  for I := 0 to F4.FC - 1 do
    if dep_0040BE30(Name, F4.dep_0089DF30(I).F8) then begin
      Result := F4.dep_0089DF30(I);
      Break;
    end;
  if Result = nil then begin
    Result := dep_005E05F8.dep_005E0A78(Self);
    Result.F8 := Name;
    F4.dep_0089DD90(Result);
  end;
end;
end.
