unit GB00840930;
//keep ["TC00837E0C"]
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Byte;
  F9: Boolean;
  Pad0: array[0..1] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: Integer;
  F18: Integer;
  function sub_00840930(Source: TObject): Boolean;
end;
TC00837E0C = class(TX)
end;
implementation
function TX.sub_00840930(Source: TObject): Boolean;
begin
  if not F9 and (Source <> Self) and (Source is TC00837E0C) then begin
    with TC00837E0C(Source) do begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14 := F14;
      Self.F18 := F18;
    end;
    Result := True;
  end else
    Result := False;
end;
end.
