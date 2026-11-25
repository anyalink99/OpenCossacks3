unit GB0058DEC4;
interface
type
TVec = record X, Y, Z: Single; end;
TR = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_008959F8(const Name: AnsiString): TObject;
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
  function dep_008977B8(var V: TVec; const Name: AnsiString; N: Integer): Boolean;
  function dep_00895F10(var F: Single; const Name: AnsiString): Boolean;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(R: TR);
  function dep_008990A4(I: Integer): TR;
end;
TD008986C0C = class of TD008986C0;
TA = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TObject;
  procedure dep_004EF2C0(const S: AnsiString);
end;
TB = class(TObject)
  procedure dep_0058B820(const S: AnsiString);
end;
TC = class(TObject)
  procedure dep_0058CC60(O: TObject);
end;
TG = class(TObject)
  procedure dep_00890D00(const V: TVec);
end;
TV = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA;
  Pad1: array[0..$B0-$A4-1] of Byte;
  FB0, FB1: Boolean;
  Pad2: array[0..$B4-$B2-1] of Byte;
  FB4, FB8: TC;
  Pad3: array[0..$C4-$BC-1] of Byte;
  FC4: TB;
  Pad4: array[0..$CC-$C8-1] of Byte;
  FCC: AnsiString;
  FD0: TG;
  Pad5: array[0..$E0-$D4-1] of Byte;
  FE0, FE4, FE8: Single;
  procedure dep_004CED44(B: Byte);
  procedure sub_0058DEC4(R: TR);
end;
var dep_00894E68: TD008986C0C;
  dep_008F708C: array[0..2] of AnsiString;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Byte;
function dep_004C3618(const S: AnsiString): Boolean;
procedure dep_004F1A78(A: TObject; const S: AnsiString);
implementation
function TR.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TR.dep_008959F8(const Name: AnsiString): TObject; begin Result := nil; end;
function TR.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_008977B8(var V: TVec; const Name: AnsiString; N: Integer): Boolean; begin Result := False; end;
function TR.dep_00895F10(var F: Single; const Name: AnsiString): Boolean; begin Result := False; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(R: TR); begin end;
function TD008986C0.dep_008990A4(I: Integer): TR; begin Result := nil; end;
procedure TA.dep_004EF2C0(const S: AnsiString); begin end;
procedure TB.dep_0058B820(const S: AnsiString); begin end;
procedure TC.dep_0058CC60(O: TObject); begin end;
procedure TG.dep_00890D00(const V: TVec); begin end;
procedure TV.dep_004CED44(B: Byte); begin end;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Byte; begin Result := 0; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure dep_004F1A78(A: TObject; const S: AnsiString); begin end;
procedure TV.sub_0058DEC4(R: TR);
var B: Boolean; S: AnsiString; F: Single; V: TVec; L: TD008986C0;
begin
  L := dep_00894E68.dep_008986C0;
  L.dep_0089917C(R);
  R := L.dep_008990A4(0);
  if R <> nil then begin
    if R.dep_00895F6C(S, 'materiallibrary.loadfromfile') and dep_004C3618(S) then begin
      FCC := S;
      dep_004F1A78(FA0.F38, FCC);
    end;
    if R.dep_00895F6C(S, 'libmaterialname') then FA0.dep_004EF2C0(S);
    if R.dep_00895DFC(B, 'visible') then FB0 := B;
    if R.dep_00895DFC(B, 'active') then FB1 := B;
    if R.dep_00895F6C(S, 'stars.loadfromfile') and dep_004C3618(S) then FC4.dep_0058B820(S);
    FB4.dep_0058CC60(R.dep_008959F8('upskydomeband'));
    FB8.dep_0058CC60(R.dep_008959F8('downskydomeband'));
    if R.dep_008977B8(V, 'ScaleFactor', 3) then FD0.dep_00890D00(V);
    if R.dep_00895F10(F, 'FocalLength') then FE0 := F;
    if R.dep_00895F10(F, 'SceneScaleX') then FE4 := F;
    if R.dep_00895F10(F, 'SceneScaleY') then FE8 := F;
    dep_004CED44(dep_00895358(dep_008F708C, R.dep_00896BAC('CamInvarianceMode', ''), 1));
  end;
  L.Free;
end;

end.
