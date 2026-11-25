unit GB005E2B68;
interface
type
TV = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function V3(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
  procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual;
  procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual;
  function V14(const S: AnsiString): Integer; virtual;
  procedure V15; virtual; procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
end;
TN = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: AnsiString;
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
end;
TQ = class(TObject)
  procedure dep_005E26F0;
  procedure dep_005E283C(O: TObject; P: Pointer);
end;
T30 = class(TObject)
  procedure dep_00862854(const S: AnsiString);
end;
TC00894E68 = class(TObject)
  constructor dep_008986C0;
  procedure dep_008990CC(const S: AnsiString);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TObject;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: T30;
  Pad1: array[0..$38-$34-1] of Byte;
  F38: TV;
  F3C: TV;
  F40: AnsiString;
  F44: AnsiString;
  F48: AnsiString;
  F4C: TQ;
  Pad2: array[0..$54-$50-1] of Byte;
  F54: TQ;
  F58: AnsiString;
  F5C: AnsiString;
  F60: AnsiString;
  F64: TQ;
  F68: AnsiString;
  F6C: AnsiString;
  F70: AnsiString;
  F74: AnsiString;
  F78: Integer;
  Pad3: array[0..$80-$7C-1] of Byte;
  F80: Double;
  F88: AnsiString;
  F8C: AnsiString;
  F90: AnsiString;
  F94: AnsiString;
  F98: AnsiString;
  F9C: AnsiString;
  procedure sub_005E2B68(Node: TN);
end;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
procedure TV.V0; begin end; procedure TV.V1; begin end; procedure TV.V2; begin end;
function TV.V3(I: Integer): AnsiString; begin Result := ''; end;
procedure TV.V4; begin end;
function TV.V5: Integer; begin Result := 0; end;
procedure TV.V6; begin end; procedure TV.V7; begin end; procedure TV.V8; begin end; procedure TV.V9; begin end;
procedure TV.V10; begin end; procedure TV.V11; begin end; procedure TV.V12; begin end; procedure TV.V13; begin end;
function TV.V14(const S: AnsiString): Integer; begin Result := 0; end;
procedure TV.V15; begin end; procedure TV.V16; begin end;
procedure TV.V17; begin end;
procedure TV.V18; begin end;
procedure TV.V19; begin end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TN.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
procedure TQ.dep_005E26F0; begin end;
procedure TQ.dep_005E283C(O: TObject; P: Pointer); begin end;
procedure T30.dep_00862854(const S: AnsiString); begin end;
constructor TC00894E68.dep_008986C0; begin end;
procedure TC00894E68.dep_008990CC(const S: AnsiString); begin end;
function TC00894E68.dep_0089909C: Integer; begin Result := 0; end;
function TC00894E68.dep_008990A4(I: Integer): TObject; begin Result := nil; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_005E2B68(Node: TN);
var S: AnsiString; I: Integer; L: TC00894E68; J: Integer; C: TN;
begin
  if Node <> nil then begin
    F38.V19;
    F54.dep_005E26F0;
    F64.dep_005E26F0;
    F80 := 0;
    F3C.V17;
    F4C.dep_005E26F0;
    C := Node.dep_008959F8('statemachine');
    if C <> nil then begin
      S := C.dep_00896BAC('file', '');
      F30.dep_00862854(S);
      F40 := C.dep_00896BAC('OnInitial', '');
      F44 := C.dep_00896BAC('OnAfterLoad', '');
      F48 := C.dep_00896BAC('OnBeforeSave', '');
      F58 := C.dep_00896BAC('CustomOnInitial', '');
      F5C := C.dep_00896BAC('CustomOnAfterLoad', '');
      F60 := C.dep_00896BAC('CustomOnBeforeSave', '');
      F68 := C.dep_00896BAC('QuestOnInitial', '');
      F6C := C.dep_00896BAC('QuestOnAfterLoad', '');
      F70 := C.dep_00896BAC('QuestOnBeforeSave', '');
      F74 := C.dep_00896BAC('QuestOnProgress', '');
      F78 := C.dep_00896A8C('QuestProgressInterval', 1000);
      F88 := C.dep_00896BAC('QuestOnAfterBattle', '');
      F8C := C.dep_00896BAC('QuestOnBeforeBattle', '');
      F90 := C.dep_00896BAC('QuestOnChangeArmy', '');
      F94 := C.dep_00896BAC('QuestOnChangeInventory', '');
      F98 := C.dep_00896BAC('QuestOnCollideObject', '');
      F9C := C.dep_00896BAC('QuestOnUncollideObject', '');
    end;
    Node := Node.dep_008959F8('queries');
    if Node <> nil then
      for I := 0 to Node.dep_008959B0 - 1 do begin
        C := Node.dep_00895D5C(I);
        F3C.V14(C.F10);
      end;
    L := TC00894E68.dep_008986C0;
    for I := 0 to F3C.V5 - 1 do begin
      if dep_004C3618(F3C.V3(I)) then begin
        L.dep_008990CC(F3C.V3(I));
        for J := 0 to L.dep_0089909C - 1 do
          F4C.dep_005E283C(L.dep_008990A4(J), nil);
      end;
    end;
    L.Destroy;
  end;
end;
end.
