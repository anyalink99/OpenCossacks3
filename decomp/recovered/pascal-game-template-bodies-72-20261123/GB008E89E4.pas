unit GB008E89E4;
interface
type
TN = class(TObject)
  function dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString;
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
  procedure dep_008971C4(const S1, S2: AnsiString);
end;
TF4 = class(TObject)
  function dep_008990A4(I: Integer): TN;
end;
TV008E89E4 = class(TObject)
  F4: TF4;
  function dep_008E81B4: Integer;
  function dep_008E82B8(I: Integer): TN;
  procedure sub_008E89E4(const A, B: AnsiString; const C: AnsiString);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function TN.dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString; begin end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
procedure TN.dep_008971C4(const S1, S2: AnsiString); begin end;
function TF4.dep_008990A4(I: Integer): TN; begin Result := nil; end;
function TV008E89E4.dep_008E81B4: Integer; begin Result := 0; end;
function TV008E89E4.dep_008E82B8(I: Integer): TN; begin Result := nil; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TV008E89E4.sub_008E89E4(const A, B: AnsiString; const C: AnsiString);
var I: Integer; X: TN; J: Integer; Item: TN;
begin
  for I := 0 to dep_008E81B4 - 1 do
  begin
    Item := dep_008E82B8(I);
    if dep_0040BE30(Item.dep_00896BAC('name', ''), A) then
    begin
      if dep_0040BE30(Item.dep_00896BAC('gui.class', ''), 'list') then
      begin
        X := Item.dep_008959F8('values');
        for J := 0 to X.dep_008959B0 - 1 do
          if dep_0040BE30(X.dep_00895D5C(J).dep_00896BAC('Key', ''), B) then
          begin
            F4.dep_008990A4(0).dep_008971C4('engine.static.' + A + C, X.dep_00895D5C(J).dep_00896BAC('value', ''));
            Exit;
          end;
      end
      else
        F4.dep_008990A4(0).dep_008971C4('engine.static.' + A + C, B);
      Exit;
    end;
  end;
end;
end.
