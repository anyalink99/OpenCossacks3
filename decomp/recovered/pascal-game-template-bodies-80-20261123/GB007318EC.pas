unit GB007318EC;
interface
type
TQ = class(TObject)
  procedure dep_00731184(N: TObject);
end;
TN = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TObject;
end;
TE = class(TObject)
  function dep_008959F8(const S: AnsiString): TN;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(const S: AnsiString);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TE;
end;
TD008986C0C = class of TD008986C0;
TX = class(TObject)
  procedure dep_00425D38;
  function dep_007313DC: TQ;
  procedure sub_007318EC(const S: AnsiString);
end;
var dep_00894E68: TD008986C0C;
implementation
procedure TQ.dep_00731184(N: TObject); begin end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TObject; begin Result := nil; end;
function TE.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(const S: AnsiString); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TE; begin Result := nil; end;
procedure TX.dep_00425D38; begin end;
function TX.dep_007313DC: TQ; begin Result := nil; end;
procedure TX.sub_007318EC(const S: AnsiString);
var L: TD008986C0; N: TN; Q: TQ; I: Integer;
begin
  dep_00425D38;
  L := dep_00894E68.dep_008986C0;
  L.dep_0089917C(S);
  if L.dep_0089909C > 0 then
  begin
    N := L.dep_008990A4(0).dep_008959F8('ClimaticZones');
    if N <> nil then
      for I := 0 to N.dep_008959B0 - 1 do
      begin
        Q := dep_007313DC;
        Q.dep_00731184(N.dep_00895D5C(I));
      end;
  end;
  L.Free;
end;
end.
