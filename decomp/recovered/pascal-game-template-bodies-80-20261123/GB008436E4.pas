unit GB008436E4;
interface
type
TA = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(S: TObject); virtual;
end;
TC00838818 = class(TObject)
  Pad0: array[0..4] of Byte;
  F9: Boolean;
  Pad1: array[0..1] of Byte;
  FC, F10, F14: AnsiString;
  F18: Byte;
  Pad2: array[0..2] of Byte;
  F1C: TA;
  F20: AnsiString;
  F24: Byte;
  Pad3: array[0..2] of Byte;
  F28: TA;
  F2C: Byte;
  Pad4: array[0..2] of Byte;
  F30: AnsiString;
  F34: Byte;
  function sub_008436E4(Src: TObject): Boolean;
end;
implementation
procedure TA.V0; begin end;
procedure TA.V1; begin end;
procedure TA.Assign(S: TObject); begin end;
function TC00838818.sub_008436E4(Src: TObject): Boolean;
begin
  if (not F9) and (Src <> Self) and (Src is TC00838818) then
  begin
    FC := TC00838818(Src).FC;
    F10 := TC00838818(Src).F10;
    F14 := TC00838818(Src).F14;
    F18 := TC00838818(Src).F18;
    F1C.Assign(TC00838818(Src).F1C);
    F20 := TC00838818(Src).F20;
    F24 := TC00838818(Src).F24;
    F28.Assign(TC00838818(Src).F28);
    F2C := TC00838818(Src).F2C;
    F30 := TC00838818(Src).F30;
    F34 := TC00838818(Src).F34;
    Result := True;
  end
  else
    Result := False;
end;
end.
