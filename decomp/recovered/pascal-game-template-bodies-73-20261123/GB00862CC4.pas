unit GB00862CC4;
interface
type
TS8 = set of (e0, e1, e2, e3, e4, e5, e6, e7);
TN = class(TObject)
  function dep_00895430(const Name: AnsiString): TN;
  procedure dep_008971C4(const Name, V: AnsiString);
  procedure dep_00897C50(const Name, V: AnsiString; B: Boolean);
  procedure dep_00896E90(const Name: AnsiString; B: Boolean);
  procedure dep_00897B0C(const Name, V: AnsiString; B: Boolean);
end;
TI = class(TObject)
  F4: AnsiString;
  F8: AnsiString;
  FC: AnsiString;
  F10: Word;
  F12: TS8;
  F14: AnsiString;
  F18: Boolean;
  Pad0: array[0..$20-$19-1] of Byte;
  F20: AnsiString;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  function dep_00864888: Boolean;
end;
TVars = class(TObject)
  procedure dep_00866078(N: TN);
end;
TV = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TVars;
  function dep_00863B54: Integer;
  function dep_00863AA0(I: Integer): TI;
  function dep_00863B2C: AnsiString;
  procedure sub_00862CC4(X: TN);
end;
implementation
function TN.dep_00895430(const Name: AnsiString): TN; begin Result := nil; end;
procedure TN.dep_008971C4(const Name, V: AnsiString); begin end;
procedure TN.dep_00897C50(const Name, V: AnsiString; B: Boolean); begin end;
procedure TN.dep_00896E90(const Name: AnsiString; B: Boolean); begin end;
procedure TN.dep_00897B0C(const Name, V: AnsiString; B: Boolean); begin end;
procedure TI.V0; begin end;
procedure TI.V1; begin end;
procedure TI.V2; begin end;
procedure TI.V3; begin end;
procedure TI.V4; begin end;
procedure TI.V5; begin end;
procedure TI.V6; begin end;
procedure TI.V7; begin end;
procedure TI.V8; begin end;
procedure TI.V9; begin end;
procedure TI.V10; begin end;
function TI.dep_00864888: Boolean; begin Result := False; end;
procedure TVars.dep_00866078(N: TN); begin end;
function TV.dep_00863B54: Integer; begin Result := 0; end;
function TV.dep_00863AA0(I: Integer): TI; begin Result := nil; end;
function TV.dep_00863B2C: AnsiString; begin end;
procedure TV.sub_00862CC4(X: TN);
var N, E: TN; I: Integer;
begin
  N := X.dep_00895430('States');
  for I := 0 to dep_00863B54 - 1 do begin
    E := N.dep_00895430('*');
    E.dep_008971C4('Name', dep_00863AA0(I).F8);
    if not dep_00863AA0(I).dep_00864888 then
      E.dep_00897C50('Description', dep_00863AA0(I).FC, True);
    if e0 in dep_00863AA0(I).F12 then E.dep_00896E90('ScenarioRecord', True);
    if e2 in dep_00863AA0(I).F12 then E.dep_00896E90('LanClientRecord', True);
    if e1 in dep_00863AA0(I).F12 then E.dep_00896E90('LanServerRecord', True);
    if e3 in dep_00863AA0(I).F12 then E.dep_00896E90('LanClientExecute', True);
    if e4 in dep_00863AA0(I).F12 then E.dep_00896E90('UsedFile', True);
    E.dep_008971C4('UsedFileName', dep_00863AA0(I).F14);
    if dep_00863AA0(I).dep_00864888 then begin
      if dep_00863AA0(I).F18 then dep_00863AA0(I).V10;
    end else
      E.dep_00897B0C('Code', dep_00863AA0(I).F20, True);
    dep_00863AA0(I).F18 := False;
  end;
  E := N.dep_00895430('*');
  E.dep_008971C4('CurrentState', dep_00863B2C);
  F18.dep_00866078(E.dep_00895430('Variables'));
end;

end.
