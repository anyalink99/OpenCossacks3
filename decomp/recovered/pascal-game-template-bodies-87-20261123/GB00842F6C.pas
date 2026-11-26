unit GB00842F6C;
//keep ["TC0083876C"]
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Byte;
  F9: Boolean;
  Pad0: array[0..1] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  F19: Byte;
  F1A: Byte;
  F1B: Byte;
  F1C: Integer;
  F20: Byte;
  F21: Byte;
  function sub_00842F6C(Source: TObject): Boolean;
end;
TC0083876C = class(TX)
end;
implementation
function TX.sub_00842F6C(Source: TObject): Boolean;
begin
  if not F9 and (Source <> Self) and (Source is TC0083876C) then begin
    with TC0083876C(Source) do begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14 := F14;
      Self.F18 := F18;
      Self.F19 := F19;
      Self.F1B := F1B;
      Self.F1C := F1C;
      Self.F20 := F20;
      Self.F21 := F21;
      Self.F1A := F1A;
    end;
    Result := True;
  end else
    Result := False;
end;
end.
