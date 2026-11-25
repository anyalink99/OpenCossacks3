unit GB008E8E10;
interface
type
TN = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TR = class(TObject)
  procedure dep_008971C4(const S1, S2: AnsiString);
end;
TL = class(TObject)
  function dep_008990A4(I: Integer): TR;
end;
TX = class(TObject)
  F4: TL;
  function dep_008E8204: Integer;
  function dep_008E836C(I: Integer): TN;
  procedure sub_008E8E10(const A, B: AnsiString);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
procedure TR.dep_008971C4(const S1, S2: AnsiString); begin end;
function TL.dep_008990A4(I: Integer): TR; begin Result := nil; end;
function TX.dep_008E8204: Integer; begin Result := 0; end;
function TX.dep_008E836C(I: Integer): TN; begin Result := nil; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_008E8E10(const A, B: AnsiString);
var I: Integer; L: TN; N: TN; J: Integer;
begin
  for I := 0 to dep_008E8204 - 1 do begin
    N := dep_008E836C(I);
    if dep_0040BE30(N.dep_00896BAC('name', ''), A) then begin
      if dep_0040BE30(N.dep_00896BAC('gui.class', ''), 'list') then begin
        L := N.dep_008959F8('values');
        for J := 0 to L.dep_008959B0 - 1 do
          if dep_0040BE30(L.dep_00895D5C(J).dep_00896BAC('Key', ''), B) then begin
            F4.dep_008990A4(0).dep_008971C4('resource.static.' + A, L.dep_00895D5C(J).dep_00896BAC('value', ''));
            Exit;
          end;
        Exit;
      end else begin
        F4.dep_008990A4(0).dep_008971C4('resource.static.' + A, B);
        Exit;
      end;
    end;
  end;
end;
end.
