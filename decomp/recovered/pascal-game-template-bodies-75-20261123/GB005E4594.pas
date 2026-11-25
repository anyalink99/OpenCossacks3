unit GB005E4594;
interface
type
TN = class(TObject)
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_008990CC(Src: TN);
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TF18 = class(TObject)
  procedure dep_00865F30(N: TN);
end;
TF30 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TF18;
end;
TM = class(TObject)
  procedure dep_005E283C(N: TN; B: Boolean);
end;
TV = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TF30;
  Pad1: array[0..11] of Byte;
  F40: AnsiString;
  F44: AnsiString;
  F48: AnsiString;
  F4C: TM;
  Pad2: array[0..3] of Byte;
  F54: TM;
  F58: AnsiString;
  F5C: AnsiString;
  F60: AnsiString;
  F64: TM;
  F68: AnsiString;
  F6C: AnsiString;
  F70: AnsiString;
  F74: AnsiString;
  F78: Integer;
  Pad3: array[0..11] of Byte;
  F88: AnsiString;
  F8C: AnsiString;
  F90: AnsiString;
  F94: AnsiString;
  F98: AnsiString;
  F9C: AnsiString;
  procedure sub_005E4594(Src: TN; B1, B2, B3, B4, B5: Boolean);
  procedure dep_005E2AE0(const S: AnsiString; A, B: Integer);
end;
var dep_00894E68: TD008986C0C;
function dep_004C3618(Src: TN): Boolean;
implementation
function dep_004C3618(Src: TN): Boolean; begin Result := False; end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TN.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_008990CC(Src: TN); begin end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TF18.dep_00865F30(N: TN); begin end;
procedure TM.dep_005E283C(N: TN; B: Boolean); begin end;
procedure TV.dep_005E2AE0(const S: AnsiString; A, B: Integer); begin end;
procedure TV.sub_005E4594(Src: TN; B1, B2, B3, B4, B5: Boolean);
var Doc: TD008986C0; Root: TN;
begin
  if dep_004C3618(Src) then begin
    Doc := dep_00894E68.dep_008986C0;
    Doc.dep_008990CC(Src);
    Root := Doc.dep_008990A4(0);
    if Root <> nil then begin
      Src := Root.dep_008959F8('statemachine');
      if Src <> nil then begin
        if B1 then begin
        F40 := Src.dep_00896BAC('OnInitial', F40);
        F44 := Src.dep_00896BAC('OnAfterLoad', F44);
        F48 := Src.dep_00896BAC('OnBeforeSave', F48);
        F58 := Src.dep_00896BAC('CustomOnInitial', F58);
        F5C := Src.dep_00896BAC('CustomOnAfterLoad', F5C);
        F60 := Src.dep_00896BAC('CustomOnBeforeSave', F60);
        F68 := Src.dep_00896BAC('QuestOnInitial', F68);
        F6C := Src.dep_00896BAC('QuestOnAfterLoad', F6C);
        F70 := Src.dep_00896BAC('QuestOnBeforeSave', F70);
        F74 := Src.dep_00896BAC('QuestOnProgress', F74);
        F78 := Src.dep_00896A8C('QuestProgressInterval', F78);
        F88 := Src.dep_00896BAC('QuestOnAfterBattle', F88);
        F8C := Src.dep_00896BAC('QuestOnBeforeBattle', F8C);
        F90 := Src.dep_00896BAC('QuestOnChangeArmy', F90);
        F94 := Src.dep_00896BAC('QuestOnChangeInventory', F94);
        F98 := Src.dep_00896BAC('QuestOnCollideObject', F98);
        F9C := Src.dep_00896BAC('QuestOnUncollideObject', F9C);
        end;
        if B2 then begin
          Src := Src.dep_008959F8('variables');
          if Src <> nil then F30.F18.dep_00865F30(Src);
        end;
      end;
      if B3 then begin
        Src := Root.dep_008959F8('queries');
        if Src <> nil then F4C.dep_005E283C(Src, True);
      end;
      if B4 then begin
        Src := Root.dep_008959F8('custom');
        if Src <> nil then F54.dep_005E283C(Src, True);
      end;
      if B5 then begin
        Src := Root.dep_008959F8('quest');
        if Src <> nil then F64.dep_005E283C(Src, True);
      end;
    end;
    Doc.Destroy;
    if F44 <> '' then dep_005E2AE0(F44, 0, 0);
    if F5C <> '' then dep_005E2AE0(F5C, 0, 0);
    if F6C <> '' then dep_005E2AE0(F6C, 0, 0);
  end;
end;
end.
