unit GB005D6200;
interface
type
TQ = class(TObject)
  procedure dep_005D570C(N: TObject);
end;
TN = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TObject;
  function dep_008959F8(const S: AnsiString): TN;
  function dep_00896A8C(const S: AnsiString; D: Integer): Integer;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_008990CC(const S: AnsiString);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TX = class(TObject)
  function dep_005D6020: TQ;
  procedure dep_005D61B0(A: Integer);
  procedure sub_005D6200(const S: AnsiString);
end;
var dep_00894E68: TD008986C0C;
implementation
procedure TQ.dep_005D570C(N: TObject); begin end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TObject; begin Result := nil; end;
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
function TN.dep_00896A8C(const S: AnsiString; D: Integer): Integer; begin Result := 0; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_008990CC(const S: AnsiString); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
function TX.dep_005D6020: TQ; begin Result := nil; end;
procedure TX.dep_005D61B0(A: Integer); begin end;
procedure TX.sub_005D6200(const S: AnsiString);
var I: Integer; L: TD008986C0; N: TN;
begin
  L := dep_00894E68.dep_008986C0;
  L.dep_008990CC(S);
  if L.dep_0089909C > 0 then
  begin
    N := L.dep_008990A4(0);
    N := N.dep_008959F8('Items');
    if N <> nil then
      for I := 0 to N.dep_008959B0 - 1 do
        dep_005D6020.dep_005D570C(N.dep_00895D5C(I));
    dep_005D61B0(L.dep_008990A4(0).dep_00896A8C('CurrentHDRIndex', 0));
  end;
  L.Free;
end;
end.
