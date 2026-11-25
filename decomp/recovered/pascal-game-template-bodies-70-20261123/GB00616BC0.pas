unit GB00616BC0;
interface
type
TW0 = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
  procedure dep_00896E90(const P0: AnsiString; P1: Boolean);
  procedure dep_008970B0(const P0: AnsiString; P1: Integer);
  procedure dep_0089713C(const P0: AnsiString; P1: Single);
  function dep_00895430(const P0: AnsiString): TW0;
end;
TW1 = class(TObject)
  function dep_00617E80: Integer;
  procedure dep_00617D30(N: TW0);
end;
TV00616BC0 = class(TObject)
  F4: Byte;
  F5: Byte;
  F6: Byte;
  F7: Byte;
  F8: Byte;
  F9: Byte;
  Pad0: array[0..1] of Byte;
  FC: AnsiString;
  F10: Integer;
  F14: Integer;
  F18: Single;
  F1C: Boolean;
  Pad1: array[0..2] of Byte;
  F20: AnsiString;
  Pad2: array[0..3] of Byte;
  F28: TW1;
  function sub_00616BC0(A: TW0): Boolean;
end;
var
  dep_008FA324: array[0..2] of AnsiString;
  dep_008FA330: array[0..3] of AnsiString;
  dep_008FA340: array[0..5] of AnsiString;
  dep_008FA358: array[0..1] of AnsiString;
  dep_008FA360: array[0..1] of AnsiString;
implementation
procedure TW0.dep_008971C4(const P0: AnsiString; const P1: AnsiString);
begin end;
procedure TW0.dep_00896E90(const P0: AnsiString; P1: Boolean);
begin end;
procedure TW0.dep_008970B0(const P0: AnsiString; P1: Integer);
begin end;
procedure TW0.dep_0089713C(const P0: AnsiString; P1: Single);
begin end;
function TW0.dep_00895430(const P0: AnsiString): TW0;
begin Result := nil; end;
function TW1.dep_00617E80: Integer;
begin Result := 0; end;
procedure TW1.dep_00617D30(N: TW0);
begin end;
function TV00616BC0.sub_00616BC0(A: TW0): Boolean;
begin
  if A <> nil then begin
  A.dep_008971C4('CondEval', dep_008FA324[F4]);
  A.dep_008971C4('CondTyp', dep_008FA330[F5]);
  A.dep_008971C4('CondComp', dep_008FA340[F6]);
  A.dep_008971C4('CondNeg', dep_008FA358[F7]);
  A.dep_008971C4('CondLogNext', dep_008FA360[F8]);
  A.dep_008971C4('CondLogChildren', dep_008FA360[F9]);
  A.dep_008971C4('StackKey', FC);
  A.dep_008970B0('StackInd', F10);
  A.dep_008970B0('ValInt', F14);
  A.dep_0089713C('ValFloat', F18);
  A.dep_00896E90('ValBool', F1C);
  A.dep_008971C4('ValStr', F20);
  if F28.dep_00617E80 > 0 then
    F28.dep_00617D30(A.dep_00895430('Children'));
  Result := True;
  end else Result := False;
end;
end.
