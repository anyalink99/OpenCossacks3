unit GB0086A2B4;
interface
type
TS8 = set of 0..7;
TN = class(TObject)
  procedure dep_00898004(const Name: AnsiString; Names: Pointer; Size: Integer; var S; MaxIdx: Integer);
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00897A90(const Name, Def: AnsiString; B: Boolean): AnsiString;
end;
TV0086A2B4 = class(TObject)
  Pad0: array[0..$170-5] of Byte;
  F170: TS8;
  Pad1: array[0..$178-$171-1] of Byte;
  F178: AnsiString;
  F17C: AnsiString;
  procedure dep_00869E3C(const S: AnsiString);
  function dep_00869E14: AnsiString;
  procedure dep_008689D0(N: TN; B: Boolean);
  procedure sub_0086A2B4(N: TN; B: Boolean);
end;
var dep_008FAD14: array[0..1] of AnsiString;
implementation
procedure TN.dep_00898004(const Name: AnsiString; Names: Pointer; Size: Integer; var S; MaxIdx: Integer); begin end;
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TN.dep_00897A90(const Name, Def: AnsiString; B: Boolean): AnsiString; begin Result := ''; end;
procedure TV0086A2B4.dep_00869E3C(const S: AnsiString); begin end;
function TV0086A2B4.dep_00869E14: AnsiString; begin Result := ''; end;
procedure TV0086A2B4.dep_008689D0(N: TN; B: Boolean); begin end;
procedure TV0086A2B4.sub_0086A2B4(N: TN; B: Boolean);
begin
  if N <> nil then
  begin
    if B then
    begin
      F170 := [];
      F178 := '';
      F17C := '';
      dep_00869E3C('');
    end;
    dep_008689D0(N, B);
    N.dep_00898004('Events', @dep_008FAD14, 3, F170, 1);
    F178 := N.dep_00896BAC('Inherited', F178);
    F17C := N.dep_00897A90('Hint', F17C, True);
    if Length(F17C) > 1 then
      if ((F17C[Length(F17C) - 1] = #13) and (F17C[Length(F17C)] = #10)) or
        ((F17C[Length(F17C) - 1] = #10) and (F17C[Length(F17C)] = #13)) then
        Delete(F17C, Length(F17C) - 1, 2);
    dep_00869E3C(N.dep_00896BAC('HitMask', dep_00869E14));
  end;
end;
end.
