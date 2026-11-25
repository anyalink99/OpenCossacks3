unit GB00573FE4;
interface
type
TN = class(TObject)
  function dep_00895F6C(var V: AnsiString; const Name: AnsiString): Boolean;
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TL = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(P: TObject);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TLC = class of TL;
TQ = class(TObject)
  procedure dep_008462BC(const S: AnsiString);
end;
TT = class(TObject)
  Pad: array[0..$14-4-1] of Byte;
  F14: AnsiString;
  function dep_00573AD8: TQ;
end;
TX2 = class(TObject)
  Pad: array[0..$28-4-1] of Byte;
  F28: Boolean;
  procedure dep_00425D38;
  function dep_00573EFC: TT;
  procedure sub_00573FE4(P: TObject);
end;
var dep_00894E68: TLC;
implementation
function TN.dep_00895F6C(var V: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
constructor TL.dep_008986C0; begin end;
procedure TL.dep_0089917C(P: TObject); begin end;
function TL.dep_0089909C: Integer; begin Result := 0; end;
function TL.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TQ.dep_008462BC(const S: AnsiString); begin end;
function TT.dep_00573AD8: TQ; begin Result := nil; end;
procedure TX2.dep_00425D38; begin end;
function TX2.dep_00573EFC: TT; begin Result := nil; end;
procedure TX2.sub_00573FE4(P: TObject);
var I: Integer; S: AnsiString; L: TL; E: TN; T: TT; N: TN;
begin
  if P <> nil then
  begin
    F28 := True;
    dep_00425D38;
    L := dep_00894E68.dep_008986C0;
    L.dep_0089917C(P);
    N := L.dep_008990A4(0);
    if N <> nil then N := N.dep_008959F8('ObjectItems');
    if N <> nil then
      for I := 0 to N.dep_008959B0 - 1 do
      begin
        E := N.dep_00895D5C(I);
        if E.dep_00895F6C(S, 'PropertiesFileName') then
        begin
          T := dep_00573EFC;
          T.dep_00573AD8.dep_008462BC(S);
          T.F14 := S;
        end;
      end;
    L.Free;
  end;
end;
end.
