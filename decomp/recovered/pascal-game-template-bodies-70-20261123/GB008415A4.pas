unit GB008415A4;
{$G+}
interface
uses GC008415A4;
type
TW0 = class(TObject)
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
end;
TV008415A4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Byte;
  F11: Byte;
  F12: Boolean;
  Pad1: Byte;
  F14: AnsiString;
  F18: AnsiString;
  F1C: Byte;
  F1D: Byte;
  function dep_008394E8(A: TW0): Boolean;
  function sub_008415A4(A: TW0): Boolean;
end;
implementation
function TW0.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
begin Result := False; end;
function TW0.dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
begin Result := False; end;
procedure TW0.dep_008971C4(const P0: AnsiString; const P1: AnsiString);
begin end;
function TV008415A4.dep_008394E8(A: TW0): Boolean;
begin Result := False; end;
function TV008415A4.sub_008415A4(A: TW0): Boolean;
var S: AnsiString;
begin
  Result := False;
  if dep_008394E8(A) then begin
    A.dep_00895F6C(FC, 'DefaultFrameAnimationName');
    S := dep_008F5D44[F10];
    A.dep_00895F6C(S, 'DefaultFrameAnimationMode');
    S := dep_008F5E2C[F11];
    A.dep_00895F6C(S, 'FrameAnimationSynchronizeOption');
    A.dep_00895DFC(F12, 'FrameAnimationSwitchChildren');
    A.dep_00895F6C(F14, 'DefaultFrameAnimationCycles');
    A.dep_008971C4('FrameAnimationCyclesLibName', F18);
    A.dep_008971C4('RandomOffsetFrameAnimationCycles', dep_008FAD80[F1C]);
    A.dep_008971C4('RandomOffsetFrameAnimation', dep_008FAD80[F1D]);
    Result := True;
  end;
end;
end.
