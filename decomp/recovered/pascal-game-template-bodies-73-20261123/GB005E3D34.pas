unit GB005E3D34;
interface
type
TN = class(TObject)
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_008990CC(const FN: AnsiString);
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TX18 = class(TObject)
  procedure dep_00865F30(N: TN);
end;
TX30 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TX18;
end;
TX64 = class(TObject)
  procedure dep_005E283C(R: TN; B: Boolean);
end;
TV = class(TObject)
  Pad0: array[4..$2F] of Byte;
  F30: TX30;
  Pad1: array[$34..$63] of Byte;
  F64: TX64;
  F68, F6C, F70, F74: AnsiString;
  F78: Integer;
  Pad2: array[$7C..$87] of Byte;
  F88, F8C, F90, F94, F98, F9C: AnsiString;
  procedure sub_005E3D34(const FN: AnsiString);
  procedure dep_005E2AE0(const S: AnsiString; A, B: Integer);
end;
var dep_00894E68: TD008986C0C;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString; begin Result := ''; end;
function TN.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_008990CC(const FN: AnsiString); begin end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TX18.dep_00865F30(N: TN); begin end;
procedure TX64.dep_005E283C(R: TN; B: Boolean); begin end;
procedure TV.dep_005E2AE0(const S: AnsiString; A, B: Integer); begin end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TV.sub_005E3D34(const FN: AnsiString);
var Root: TN; Doc: TD008986C0; N: TN;
begin
  if dep_004C3618(FN) then begin
    Doc := dep_00894E68.dep_008986C0;
    Doc.dep_008990CC(FN);
    Root := Doc.dep_008990A4(0);
    if Root <> nil then begin
      N := Root.dep_008959F8('statemachine');
      if N <> nil then begin
        F68 := N.dep_00896BAC('QuestOnInitial', F68);
        F6C := N.dep_00896BAC('QuestOnAfterLoad', F6C);
        F70 := N.dep_00896BAC('QuestOnBeforeSave', F70);
        F74 := N.dep_00896BAC('QuestOnProgress', F74);
        F78 := N.dep_00896A8C('QuestProgressInterval', F78);
        F88 := N.dep_00896BAC('QuestOnAfterBattle', F88);
        F8C := N.dep_00896BAC('QuestOnBeforeBattle', F8C);
        F90 := N.dep_00896BAC('QuestOnChangeArmy', F90);
        F94 := N.dep_00896BAC('QuestOnChangeInventory', F94);
        F98 := N.dep_00896BAC('QuestOnCollideObject', F98);
        F9C := N.dep_00896BAC('QuestOnUncollideObject', F9C);
        N := N.dep_008959F8('variables');
        if N <> nil then F30.F18.dep_00865F30(N);
      end;
      F64.dep_005E283C(Root, True);
    end;
    Doc.Destroy;
    if F6C <> '' then dep_005E2AE0(F6C, 0, 0);
  end;
end;
end.
