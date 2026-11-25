unit GB0086333C;
interface
type
TS8 = set of 0..7;
TN = class(TObject)
  procedure dep_008971C4(const N, V: AnsiString);
  procedure dep_00897C50(const N: AnsiString; P: Pointer; B: Integer);
  procedure dep_00896E90(const N: AnsiString; B: Boolean);
  procedure dep_00897B0C(const N: AnsiString; P: Pointer; B: Integer);
  function dep_00895430(const N: AnsiString): TN;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  function dep_00899DBC(A, B: Pointer; C, D: Integer): TN;
  procedure dep_00899ADC(const S: AnsiString);
end;
TD008986C0C = class of TD008986C0;
{$A1}
TIt = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Pointer;
  Pad0: array[0..$12-$10-1] of Byte;
  F12: TS8;
  Pad1: array[0..$14-$13-1] of Byte;
  F14: AnsiString;
  F18: Boolean;
  Pad2: array[0..$20-$19-1] of Byte;
  F20: Pointer;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
procedure V8; virtual; procedure V9; virtual; 
  procedure V10; virtual;
  function dep_00864888: Boolean;
end;
{$A8}
TW18 = class(TObject)
  procedure dep_00866078(N: TN);
end;
TV0086333C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TW18;
  Pad1: array[0..$28-$1C-1] of Byte;
  F28: Boolean;
  function dep_00863B54: Integer;
  function dep_00863AA0(I: Integer): TIt;
  function dep_00863B2C: AnsiString;
  procedure sub_0086333C(const FileName: AnsiString);
end;
var dep_00894E68: TD008986C0C;
implementation
procedure TN.dep_008971C4(const N, V: AnsiString); begin end;
procedure TN.dep_00897C50(const N: AnsiString; P: Pointer; B: Integer); begin end;
procedure TN.dep_00896E90(const N: AnsiString; B: Boolean); begin end;
procedure TN.dep_00897B0C(const N: AnsiString; P: Pointer; B: Integer); begin end;
function TN.dep_00895430(const N: AnsiString): TN; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
function TD008986C0.dep_00899DBC(A, B: Pointer; C, D: Integer): TN; begin Result := nil; end;
procedure TD008986C0.dep_00899ADC(const S: AnsiString); begin end;
procedure TIt.V0; begin end;
procedure TIt.V1; begin end;
procedure TIt.V2; begin end;
procedure TIt.V3; begin end;
procedure TIt.V4; begin end;
procedure TIt.V5; begin end;
procedure TIt.V6; begin end;
procedure TIt.V7; begin end;
procedure TIt.V8; begin end;
procedure TIt.V9; begin end;
procedure TIt.V10; begin end;
function TIt.dep_00864888: Boolean; begin Result := False; end;
procedure TW18.dep_00866078(N: TN); begin end;
function TV0086333C.dep_00863B54: Integer; begin Result := 0; end;
function TV0086333C.dep_00863AA0(I: Integer): TIt; begin Result := nil; end;
function TV0086333C.dep_00863B2C: AnsiString; begin Result := ''; end;
procedure TV0086333C.sub_0086333C(const FileName: AnsiString);
var I: Integer; Doc: TD008986C0; It: TIt; N: TN;
begin
  Doc := dep_00894E68.dep_008986C0;
  for I := 0 to dep_00863B54 - 1 do
  begin
    It := dep_00863AA0(I);
    N := Doc.dep_00899DBC(nil, nil, 0, 0);
    N.dep_008971C4('Name', It.F8);
    if not It.dep_00864888 then
      N.dep_00897C50('Description', It.FC, 1);
    if 0 in It.F12 then N.dep_00896E90('ScenarioRecord', True);
    if 2 in It.F12 then N.dep_00896E90('LanClientRecord', True);
    if 1 in It.F12 then N.dep_00896E90('LanServerRecord', True);
    if 3 in It.F12 then N.dep_00896E90('LanClientExecute', True);
    if 4 in It.F12 then N.dep_00896E90('UsedFile', True);
    N.dep_008971C4('UsedFileName', It.F14);
    if It.dep_00864888 then
    begin
      if It.F18 then It.V10;
    end
    else
      N.dep_00897B0C('Code', It.F20, 1);
    It.F18 := False;
  end;
  N := Doc.dep_00899DBC(nil, nil, 0, 0);
  N.dep_008971C4('CurrentState', dep_00863B2C);
  N.dep_00896E90('SaveVariables', F28);
  if F28 then
    F18.dep_00866078(N.dep_00895430('Variables'));
  Doc.dep_00899ADC(FileName);
  Doc.Free;
end;
end.
