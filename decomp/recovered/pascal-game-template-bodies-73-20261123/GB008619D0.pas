unit GB008619D0;
{$G+}
interface
uses GC008619D0;
type
TR = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00895F10(var F: Single; const Name: AnsiString): Boolean;
  function dep_00895E58(var I: Integer; const Name: AnsiString): Boolean;
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(A: TObject);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TR;
end;
TD008986C0C = class of TD008986C0;
TItem = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC, F10: AnsiString;
  F14, F18, F1C: Integer;
  F20, F24, F28, F2C, F30, F34: Single;
  F38, F3C: Integer;
  F40: Integer;
  F44: Boolean;
  F45: Byte;
  F46: Byte;
  procedure dep_00514ADC(const S: AnsiString);
  procedure dep_00514C24(I: Integer);
end;
TList = class(TObject)
  function dep_00514CF4: TItem;
end;
TV = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TList;
  procedure dep_00861958;
  procedure sub_008619D0(A: TObject);
end;
var
  dep_00894E68: TD008986C0C;
function dep_00895358(const Names: array of AnsiString; const S: AnsiString; Def: Integer): Byte;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
function TR.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TR.dep_00895F10(var F: Single; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895E58(var I: Integer; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean; begin Result := False; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(A: TObject); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TR; begin Result := nil; end;
procedure TItem.dep_00514ADC(const S: AnsiString); begin end;
procedure TItem.dep_00514C24(I: Integer); begin end;
function TList.dep_00514CF4: TItem; begin Result := nil; end;
procedure TV.dep_00861958; begin end;
function dep_00895358(const Names: array of AnsiString; const S: AnsiString; Def: Integer): Byte; begin Result := 0; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TV.sub_008619D0(A: TObject);
var S: AnsiString; F: Single; Iv: Integer; B: Boolean; I: Integer; X: TD008986C0; S2: AnsiString; N: TR; Item: TItem;
begin
  dep_00861958;
  X := dep_00894E68.dep_008986C0;
  X.dep_0089917C(A);
  for I := 0 to X.dep_0089909C - 1 do begin
    N := X.dep_008990A4(I);
    Item := F30.dep_00514CF4;
    S2 := '';
    if N.dep_00895F6C(S, 'Name') then S2 := S;
    if N.dep_00895F6C(S, 'Path') then begin
      Item.F10 := S;
      if dep_004C3618(Item.F10) then Item.dep_00514ADC(Item.F10);
    end;
    if N.dep_00895E58(Iv, 'DefSoundGroup') then Item.F18 := Iv;
    if N.dep_00895E58(Iv, 'DefPriority') then Item.F1C := Iv;
    if N.dep_00895F10(F, 'DefVolume') then Item.F20 := F;
    if N.dep_00895F10(F, 'DefMinDistance') then Item.F24 := F;
    if N.dep_00895F10(F, 'DefMaxDistance') then Item.F28 := F;
    if N.dep_00895F10(F, 'DefInsideConeAngle') then Item.F2C := F;
    if N.dep_00895F10(F, 'DefOutsideConeAngle') then Item.F30 := F;
    if N.dep_00895F10(F, 'DefConeOutsideVolume') then Item.F34 := F;
    if N.dep_00895E58(Iv, 'DefNbLoops') then Item.F38 := Iv;
    if N.dep_00895E58(Iv, 'DefFrequency') then Item.F3C := Iv;
    if N.dep_00895E58(Iv, 'DefRandomOffset') then Item.dep_00514C24(Iv);
    if N.dep_00895DFC(B, 'DefKillSndOutOfRad') then Item.F44 := B;
    Item.F46 := dep_00895358(dep_008F5EB8, N.dep_00896BAC('VolumeGroup', ''), 0);
    Item.FC := S2;
  end;
  X.Destroy;
end;
end.
