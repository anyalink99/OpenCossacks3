unit GB0083EFEC;
interface
type
TV = class(TObject)
  procedure vm0(P: TObject); virtual; abstract;
end;
TN = class(TObject)
  function dep_008959F8(const S: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TObject;
end;
TX = class(TObject)
  function dep_0083959C(P: TN): Boolean;
  procedure dep_0083F36C;
  function dep_0083F348: TV;
  function sub_0083EFEC(P: TN): Boolean;
end;
implementation
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TObject; begin Result := nil; end;
function TX.dep_0083959C(P: TN): Boolean; begin Result := False; end;
procedure TX.dep_0083F36C; begin end;
function TX.dep_0083F348: TV; begin Result := nil; end;
function TX.sub_0083EFEC(P: TN): Boolean;
var I: Integer;
begin
  Result := False;
  Result := Result; Result := Result; Result := Result; Result := Result; Self := Self; Self := Self;
  if dep_0083959C(P) then
  begin
    dep_0083F36C;
    P := P.dep_008959F8('Mesh');
    if P <> nil then
      for I := 0 to P.dep_008959B0 - 1 do
        dep_0083F348.vm0(P.dep_00895D5C(I));
    Result := True;
  end;
end;
end.
