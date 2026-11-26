unit GB005137FC;
interface
type
TR = record O: TObject; S: AnsiString; end;
PR = ^TR;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_00424D50(I: Integer): PR;
  function sub_005137FC(S: AnsiString): TObject;
end;
function dep_0040BE88(const S: AnsiString): AnsiString;
implementation
function dep_0040BE88(const S: AnsiString): AnsiString; begin end;
function TX.dep_00424D50(I: Integer): PR; begin Result := nil; end;
function TX.sub_005137FC(S: AnsiString): TObject;
var I: Integer; P: PR;
begin
  S := dep_0040BE88(S);
  for I := F8 - 1 downto 0 do
  begin
    P := dep_00424D50(I);
    if (P.S = S) or ('.' + P.S = S) then
    begin
      Result := P.O;
      Exit;
    end;
  end;
  Result := nil;
end;
end.
