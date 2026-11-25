unit GB005E3A6C;
interface
type
TN = class(TObject)
  function dep_00895430(const Name: AnsiString): TN;
  procedure dep_00897E44(const Name, V: AnsiString; const D: AnsiString);
  procedure dep_00897DB8(const Name: AnsiString; V: Integer; D: Integer);
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  function dep_00899DBC(A, B, C, D: Integer): TN;
  procedure dep_0089940C(const S: AnsiString);
end;
TD008986C0C = class of TD008986C0;
TW18 = class(TObject)
  procedure dep_00866078(N: TN);
end;
TW30 = class(TObject)
  Pad0: array[0..$13] of Byte;
  F18: TW18;
end;
TW64 = class(TObject)
  procedure dep_005E28AC(N: TN);
end;
TV005E3A6C = class(TObject)
  Pad0: array[0..$2B] of Byte;
  F30: TW30;
  Pad1: array[0..$2F] of Byte;
  F64: TW64;
  F68: AnsiString;
  F6C: AnsiString;
  F70: AnsiString;
  F74: AnsiString;
  F78: Integer;
  Pad2: array[0..$B] of Byte;
  F88: AnsiString;
  F8C: AnsiString;
  F90: AnsiString;
  F94: AnsiString;
  F98: AnsiString;
  F9C: AnsiString;
  procedure dep_005E2AE0(const S: AnsiString; A: Integer; B: Integer);
  procedure sub_005E3A6C(const FileName: AnsiString);
end;
var dep_00894E68: TD008986C0C;
implementation
function TN.dep_00895430(const Name: AnsiString): TN; begin Result := nil; end;
procedure TN.dep_00897E44(const Name, V: AnsiString; const D: AnsiString); begin end;
procedure TN.dep_00897DB8(const Name: AnsiString; V: Integer; D: Integer); begin end;
constructor TD008986C0.dep_008986C0; begin end;
function TD008986C0.dep_00899DBC(A, B, C, D: Integer): TN; begin Result := nil; end;
procedure TD008986C0.dep_0089940C(const S: AnsiString); begin end;
procedure TW18.dep_00866078(N: TN); begin end;
procedure TW64.dep_005E28AC(N: TN); begin end;
procedure TV005E3A6C.dep_005E2AE0(const S: AnsiString; A: Integer; B: Integer); begin end;
procedure TV005E3A6C.sub_005E3A6C(const FileName: AnsiString);
var D: TD008986C0; R, N: TN;
begin
  if FileName <> '' then begin
    if F70 <> '' then dep_005E2AE0(F70, 0, 0);
    D := dep_00894E68.dep_008986C0;
    R := D.dep_00899DBC(0, 0, 0, 0);
    N := R.dep_00895430('statemachine');
    N.dep_00897E44('QuestOnInitial', F68, '');
    N.dep_00897E44('QuestOnAfterLoad', F6C, '');
    N.dep_00897E44('QuestOnBeforeSave', F70, '');
    N.dep_00897E44('QuestOnProgress', F74, '');
    N.dep_00897DB8('QuestProgressInterval', F78, 0);
    N.dep_00897E44('QuestOnAfterBattle', F88, '');
    N.dep_00897E44('QuestOnBeforeBattle', F8C, '');
    N.dep_00897E44('QuestOnChangeArmy', F90, '');
    N.dep_00897E44('QuestOnChangeInventory', F94, '');
    N.dep_00897E44('QuestOnCollideObject', F98, '');
    N.dep_00897E44('QuestOnUncollideObject', F9C, '');
    N := N.dep_00895430('variables');
    F30.F18.dep_00866078(N);
    F64.dep_005E28AC(R);
    D.dep_0089940C(FileName);
    D.Destroy;
  end;
end;
end.
