unit GB008941A4;
interface
type
TE = class(TObject)
  Pad: array[0..$14-4-1] of Byte;
  F14: Boolean;
  function dep_00892AB4(const S: AnsiString): Integer;
end;
PEArr = ^TEArr;
TEArr = array[0..10000] of TE;
TL = class(TObject)
  F4: Integer; F8: PEArr; FC: Integer;
end;
TX = class(TObject)
  F4: Integer; F8: AnsiString; FC: TE; F10: Boolean;
  Pad: array[0..$24-$11-1] of Byte;
  F24: TL;
  function dep_008940FC(P: Pointer): AnsiString;
  function sub_008941A4(P: Pointer): Boolean;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TE.dep_00892AB4(const S: AnsiString): Integer; begin Result := 0; end;
function TX.dep_008940FC(P: Pointer): AnsiString; begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_008941A4(P: Pointer): Boolean;
var S: AnsiString; I: Integer; E: TE;
begin
  S := dep_008940FC(P);
  if F10 then
    Result := False
  else if (F8 <> '') and dep_0040BE30(S, F8) then
    Result := (F4 >= 0) and (FC <> nil)
  else
  begin
    Result := False;
    F8 := S;
    F4 := -1;
    FC := nil;
    for I := F24.FC - 1 downto 0 do
    begin
      E := F24.F8^[I];
      if not E.F14 then
        F4 := E.dep_00892AB4(S);
      if F4 >= 0 then
      begin
        FC := E;
        Result := True;
        Exit;
      end;
    end;
  end;
end;
end.
