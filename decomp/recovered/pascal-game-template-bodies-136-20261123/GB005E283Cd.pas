unit GB005E283Cd;
//sym TX.sub_005E283C
interface
type
TN = class(TObject)
  function dep_008959F8(const S: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TQ = class(TObject)
  procedure dep_005E1DB4(N: TN);
end;
TX = class(TObject)
  procedure dep_005E26F0;
  function dep_005E25BC: TQ;
  procedure sub_005E283C(R: TN; B: Boolean);
end;
implementation
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
procedure TQ.dep_005E1DB4(N: TN); begin end;
procedure TX.dep_005E26F0; begin end;
function TX.dep_005E25BC: TQ; begin Result := nil; end;
procedure TX.sub_005E283C(R: TN; B: Boolean);
var I: Integer; L, T: TN;
begin
  if R <> nil then begin
    if B then dep_005E26F0;
    L := R.dep_008959F8('queries');
    if L <> nil then
      for I := 0 to L.dep_008959B0 - 1 do begin
        T := L.dep_00895D5C(I);
        dep_005E25BC.dep_005E1DB4(T);
      end;
  end;
end;
end.
