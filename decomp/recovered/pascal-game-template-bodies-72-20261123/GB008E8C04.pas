unit GB008E8C04;
//sym=TS.sub_008E8C04
interface
type
TW1 = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TW1;
  function dep_008959F8(const S: AnsiString): TW1;
  function dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString;
end;
TG = class(TObject)
  procedure dep_008971C4(const A, B: AnsiString);
end;
TF = class(TObject)
  function dep_008990A4(I: Integer): TG;
end;
TS = class(TObject)
  F4: TF;
  function dep_008E8110: Integer;
  function dep_008E8314(I: Integer): TW1;
  procedure sub_008E8C04(const Name, Key: AnsiString);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function TW1.dep_008959B0: Integer; begin Result := 0; end;
function TW1.dep_00895D5C(I: Integer): TW1; begin Result := nil; end;
function TW1.dep_008959F8(const S: AnsiString): TW1; begin Result := nil; end;
function TW1.dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString; begin Result := ''; end;
procedure TG.dep_008971C4(const A, B: AnsiString); begin end;
function TF.dep_008990A4(I: Integer): TG; begin Result := nil; end;
function TS.dep_008E8110: Integer; begin Result := 0; end;
function TS.dep_008E8314(I: Integer): TW1; begin Result := nil; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TS.sub_008E8C04(const Name, Key: AnsiString);
var I: Integer; L: TW1; N: TW1; J: Integer;
begin
  for I := 0 to dep_008E8110 - 1 do
  begin
    N := dep_008E8314(I);
    if dep_0040BE30(N.dep_00896BAC('name', ''), Name) then
    begin
      if dep_0040BE30(N.dep_00896BAC('gui.class', ''), 'list') then
      begin
        L := N.dep_008959F8('values');
        for J := 0 to L.dep_008959B0 - 1 do
          if dep_0040BE30(L.dep_00895D5C(J).dep_00896BAC('Key', ''), Key) then
          begin
            F4.dep_008990A4(0).dep_008971C4('game.static.' + Name, L.dep_00895D5C(J).dep_00896BAC('value', ''));
            Exit;
          end;
      end
      else
        F4.dep_008990A4(0).dep_008971C4('game.static.' + Name, Key);
      Exit;
    end;
  end;
end;
end.
