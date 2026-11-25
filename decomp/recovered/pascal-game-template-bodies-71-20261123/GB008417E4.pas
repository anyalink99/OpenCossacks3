//sym TV008417E4.sub_008417E4
//extra u/gc8417e4.pas
unit GB008417E4;
{$G+}
interface
uses GC008417E4;
type
TR = class(TObject)
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
end;
TV008417E4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Byte;
  F11: Byte;
  F12: Boolean;
  F13: Byte;
  F14: AnsiString;
  F18: AnsiString;
  F1C: Byte;
  F1D: Byte;
  function dep_0083959C(R: TR): Boolean;
  function sub_008417E4(R: TR): Boolean;
end;
function dep_00895358(const Names: array of AnsiString; const S: AnsiString; Def: Integer): Integer;
implementation
function TR.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TV008417E4.dep_0083959C(R: TR): Boolean; begin Result := False; end;
function dep_00895358(const Names: array of AnsiString; const S: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TV008417E4.sub_008417E4(R: TR): Boolean;
var S: AnsiString;
begin
  Result := False;
  if dep_0083959C(R) then begin
    R.dep_00895F6C(FC, 'DefaultFrameAnimationName');
    if R.dep_00895F6C(S, 'DefaultFrameAnimationMode') then F10 := dep_00895358(dep_008F5D44, S, F10);
    if R.dep_00895F6C(S, 'FrameAnimationSynchronizeOption') then F11 := dep_00895358(dep_008F5E2C, S, F11);
    R.dep_00895DFC(F12, 'FrameAnimationSwitchChildren');
    R.dep_00895F6C(F14, 'DefaultFrameAnimationCycles');
    F18 := R.dep_00896BAC('FrameAnimationCyclesLibName', F18);
    F1C := dep_00895358(dep_008FAD80, R.dep_00896BAC('RandomOffsetFrameAnimationCycles', ''), 0);
    F1D := dep_00895358(dep_008FAD80, R.dep_00896BAC('RandomOffsetFrameAnimation', ''), 0);
    Result := True;
  end;
end;
end.
