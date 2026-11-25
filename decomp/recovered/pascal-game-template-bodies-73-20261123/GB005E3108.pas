unit GB005E3108;
interface
type
TSL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Get(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function GetCount: Integer; virtual;
end;
TF30 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: AnsiString;
end;
TN = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: AnsiString;
  function dep_00895430(const S: AnsiString): TN;
  procedure dep_00897E44(const S: AnsiString; const V: AnsiString; D: Integer);
  procedure dep_00897DB8(const S: AnsiString; V: Integer; D: Integer);
end;
TV = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TF30;
  Pad1: array[0..7] of Byte;
  F3C: TSL;
  F40, F44, F48: AnsiString;
  Pad2: array[0..$58-$4C-1] of Byte;
  F58, F5C, F60: AnsiString;
  F64: Integer;
  F68, F6C, F70, F74: AnsiString;
  F78: Integer;
  Pad3: array[0..$88-$7C-1] of Byte;
  F88, F8C, F90, F94, F98, F9C: AnsiString;
  procedure sub_005E3108(A: TN);
end;
implementation
procedure TSL.V0; begin end;
procedure TSL.V1; begin end;
procedure TSL.V2; begin end;
function TSL.Get(I: Integer): AnsiString; begin end;
procedure TSL.V4; begin end;
function TSL.GetCount: Integer; begin Result := 0; end;
function TN.dep_00895430(const S: AnsiString): TN; begin Result := nil; end;
procedure TN.dep_00897E44(const S: AnsiString; const V: AnsiString; D: Integer); begin end;
procedure TN.dep_00897DB8(const S: AnsiString; V: Integer; D: Integer); begin end;
procedure TV.sub_005E3108(A: TN);
var I: Integer; B: TN;
begin
  if A <> nil then begin
    B := A.dep_00895430('statemachine');
    if B <> nil then begin
      B.dep_00897E44('file', F30.F20, 0);
      B.dep_00897E44('OnInitial', F40, 0);
      B.dep_00897E44('OnAfterLoad', F44, 0);
      B.dep_00897E44('OnBeforeSave', F48, 0);
      B.dep_00897E44('CustomOnInitial', F58, 0);
      B.dep_00897E44('CustomOnAfterLoad', F5C, 0);
      B.dep_00897E44('CustomOnBeforeSave', F60, 0);
      B.dep_00897E44('QuestOnInitial', F68, 0);
      B.dep_00897E44('QuestOnAfterLoad', F6C, 0);
      B.dep_00897E44('QuestOnBeforeSave', F70, 0);
      B.dep_00897E44('QuestOnProgress', F74, 0);
      B.dep_00897DB8('QuestProgressInterval', F78, 0);
      B.dep_00897E44('QuestOnAfterBattle', F88, 0);
      B.dep_00897E44('QuestOnBeforeBattle', F8C, 0);
      B.dep_00897E44('QuestOnChangeArmy', F90, 0);
      B.dep_00897E44('QuestOnChangeInventory', F94, 0);
      B.dep_00897E44('QuestOnCollideObject', F98, 0);
      B.dep_00897E44('QuestOnUncollideObject', F9C, 0);
    end;
    B := A.dep_00895430('queries');
    for I := 0 to F3C.GetCount - 1 do
      B.dep_00895430('*').F10 := F3C.Get(I);
  end;
end;
end.
