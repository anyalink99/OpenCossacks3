unit GB0083675C;
interface
type
TR = class(TObject)
  function dep_008959F8(const S: AnsiString): Pointer;
  function dep_00896BAC(const S, D: AnsiString): AnsiString;
  function dep_008967B4(const S: AnsiString; D: Boolean): Boolean;
  function dep_00896844(const S: AnsiString; D: Boolean): Boolean;
  function dep_00896A8C(const S: AnsiString; D: Integer): Integer;
  function dep_00896B1C(const S: AnsiString; D: Single): Single;
end;
TW8 = class(TObject)
  procedure dep_00835030(P: Pointer);
end;
TV0083675C = class(TObject)
  F4: AnsiString;
  F8: TW8;
  Pad0: array[0..$10-$C-1] of Byte;
  F10: Boolean;
  F11: Boolean;
  F12: Boolean;
  F13: Boolean;
  F14: Integer;
  F18: Boolean;
  Pad1: array[0..$30-$19-1] of Byte;
  F30: Single;
  F34: Single;
  F38: Boolean;
  F39: Boolean;
  F3A: Boolean;
  F3C: Single;
  procedure dep_00835F28(I: Integer);
  procedure dep_00835D10(B: Boolean);
  procedure dep_00835D9C(B: Boolean);
  procedure dep_00835DB4(I: Integer);
  procedure dep_00835D28(B: Boolean);
  procedure dep_008364D0(B, C: Boolean; I: Integer);
  procedure sub_0083675C(R: TR);
end;
implementation
function TR.dep_008959F8(const S: AnsiString): Pointer; begin Result := nil; end;
function TR.dep_00896BAC(const S, D: AnsiString): AnsiString; begin Result := ''; end;
function TR.dep_008967B4(const S: AnsiString; D: Boolean): Boolean; begin Result := False; end;
function TR.dep_00896844(const S: AnsiString; D: Boolean): Boolean; begin Result := False; end;
function TR.dep_00896A8C(const S: AnsiString; D: Integer): Integer; begin Result := 0; end;
function TR.dep_00896B1C(const S: AnsiString; D: Single): Single; begin Result := 0; end;
procedure TW8.dep_00835030(P: Pointer); begin end;
procedure TV0083675C.dep_00835F28(I: Integer); begin end;
procedure TV0083675C.dep_00835D10(B: Boolean); begin end;
procedure TV0083675C.dep_00835D9C(B: Boolean); begin end;
procedure TV0083675C.dep_00835DB4(I: Integer); begin end;
procedure TV0083675C.dep_00835D28(B: Boolean); begin end;
procedure TV0083675C.dep_008364D0(B, C: Boolean; I: Integer); begin end;
procedure TV0083675C.sub_0083675C(R: TR);
begin
  if R <> nil then
  begin
    F8.dep_00835030(R.dep_008959F8('SoundCollection'));
    F4 := R.dep_00896BAC('ThreadName', '');
    F11 := R.dep_008967B4('Mute', False);
    F12 := R.dep_008967B4('Pause', False);
    F14 := R.dep_00896A8C('Priority', 0);
    F13 := R.dep_008967B4('Loops', False);
    F10 := R.dep_008967B4('Playing', False);
    F18 := R.dep_008967B4('DeferredDestroying', False);
    F30 := R.dep_00896B1C('RangeLow', 0);
    F34 := R.dep_00896B1C('RangeHigh', 0);
    F38 := R.dep_008967B4('RangeUse', False);
    F39 := R.dep_00896844('RangeVolume', False);
    F3A := True;
    F3C := 2;
    dep_00835F28(R.dep_00896A8C('ActiveSoundIndex', -1));
    dep_00835D10(F11);
    dep_00835D9C(F12);
    dep_00835DB4(F14);
    dep_00835D28(F13);
    F10 := not F10;
    dep_008364D0(not F10, False, 0);
  end;
end;
end.
