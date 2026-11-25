unit GB005E40E8;
interface
type
TN = class(TObject)
  function dep_00895430(const S: AnsiString): TN;
  procedure dep_00897E44(const N: AnsiString; const V: AnsiString; D: Integer);
  procedure dep_00897DB8(const N: AnsiString; V: Integer; D: Integer);
end;
TDoc = class(TObject)
  constructor dep_008986C0;
  function dep_00899DBC(A, B, C, D: Integer): TN;
  procedure dep_0089940C(const S: AnsiString);
end;
TDocC = class of TDoc;
TQ = class(TObject)
  procedure dep_005E28AC(N: TN);
end;
TF18 = class(TObject)
  procedure dep_00866078(N: TN);
end;
TF30 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TF18;
  Pad1: array[0..3] of Byte;
  F20: AnsiString;
end;
TV = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TF30;
  Pad1: array[0..$40-$34-1] of Byte;
  F40, F44, F48: AnsiString;
  F4C: TQ;
  Pad2: array[0..3] of Byte;
  F54: TQ;
  F58, F5C, F60: AnsiString;
  F64: TQ;
  F68, F6C, F70, F74: AnsiString;
  F78: Integer;
  Pad3: array[0..$88-$7C-1] of Byte;
  F88, F8C, F90, F94, F98, F9C: AnsiString;
  procedure dep_005E2AE0(const S: AnsiString; X: Integer; Y: Integer);
  procedure sub_005E40E8(const P: AnsiString; B1: Boolean; B2, B3, B4, B5: Boolean);
end;
var dep_00894E68: TDocC;
implementation
function TN.dep_00895430(const S: AnsiString): TN; begin Result := nil; end;
procedure TN.dep_00897E44(const N: AnsiString; const V: AnsiString; D: Integer); begin end;
procedure TN.dep_00897DB8(const N: AnsiString; V: Integer; D: Integer); begin end;
constructor TDoc.dep_008986C0; begin end;
function TDoc.dep_00899DBC(A, B, C, D: Integer): TN; begin Result := nil; end;
procedure TDoc.dep_0089940C(const S: AnsiString); begin end;
procedure TQ.dep_005E28AC(N: TN); begin end;
procedure TF18.dep_00866078(N: TN); begin end;
procedure TV.dep_005E2AE0(const S: AnsiString; X: Integer; Y: Integer); begin end;
procedure TV.sub_005E40E8(const P: AnsiString; B1: Boolean; B2, B3, B4, B5: Boolean);
var Root: TN; Doc: TDoc; N: TN;
begin
  if P <> '' then begin
    if F48 <> '' then dep_005E2AE0(F48, 0, 0);
    if F60 <> '' then dep_005E2AE0(F60, 0, 0);
    if F70 <> '' then dep_005E2AE0(F70, 0, 0);
    Doc := dep_00894E68.dep_008986C0;
    Root := Doc.dep_00899DBC(0, 0, 0, 0);
    N := Root.dep_00895430('statemachine');
    if B1 then begin
      N.dep_00897E44('file', F30.F20, 0);
      N.dep_00897E44('OnInitial', F40, 0);
      N.dep_00897E44('OnAfterLoad', F44, 0);
      N.dep_00897E44('OnBeforeSave', F48, 0);
      N.dep_00897E44('CustomOnInitial', F58, 0);
      N.dep_00897E44('CustomOnAfterLoad', F5C, 0);
      N.dep_00897E44('CustomOnBeforeSave', F60, 0);
      N.dep_00897E44('QuestOnInitial', F68, 0);
      N.dep_00897E44('QuestOnAfterLoad', F6C, 0);
      N.dep_00897E44('QuestOnBeforeSave', F70, 0);
      N.dep_00897E44('QuestOnProgress', F74, 0);
      N.dep_00897DB8('QuestProgressInterval', F78, 0);
      N.dep_00897E44('QuestOnAfterBattle', F88, 0);
      N.dep_00897E44('QuestOnBeforeBattle', F8C, 0);
      N.dep_00897E44('QuestOnChangeArmy', F90, 0);
      N.dep_00897E44('QuestOnChangeInventory', F94, 0);
      N.dep_00897E44('QuestOnCollideObject', F98, 0);
      N.dep_00897E44('QuestOnUncollideObject', F9C, 0);
    end;
    if B2 then begin
      N := N.dep_00895430('variables');
      F30.F18.dep_00866078(N);
    end;
    if B3 then begin
      N := Root.dep_00895430('queries');
      F4C.dep_005E28AC(N);
    end;
    if B4 then begin
      N := Root.dep_00895430('custom');
      F54.dep_005E28AC(N);
    end;
    if B5 then begin
      N := Root.dep_00895430('quest');
      F64.dep_005E28AC(N);
    end;
    Doc.dep_0089940C(P);
    Doc.Destroy;
  end;
end;
end.
