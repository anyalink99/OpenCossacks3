unit GB00841B38;
//keep ["TC0083823C"]
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Byte;
  F9: Boolean;
  Pad0: array[0..1] of Byte;
  FC: AnsiString;
  F10: Byte;
  F11: Byte;
  F12: Byte;
  Pad1: Byte;
  F14: AnsiString;
  F18: AnsiString;
  F1C: Byte;
  F1D: Byte;
  function sub_00841B38(Source: TObject): Boolean;
end;
TC0083823C = class(TX)
end;
implementation
function TX.sub_00841B38(Source: TObject): Boolean;
begin
  if not F9 and (Source <> Self) and (Source is TC0083823C) then begin
    with TC0083823C(Source) do begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F11 := F11;
      Self.F12 := F12;
      Self.F14 := F14;
      Self.F18 := F18;
      Self.F1C := F1C;
      Self.F1D := F1D;
    end;
    Result := True;
  end else
    Result := False;
end;
end.
