unit GB008429F4;
//keep ["TC00838630"]
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Byte;
  F9: Boolean;
  Pad0: array[0..1] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: Integer;
  F14: Integer;
  function sub_008429F4(Source: TObject): Boolean;
end;
TC00838630 = class(TX)
end;
implementation
function TX.sub_008429F4(Source: TObject): Boolean;
begin
  if not F9 and (Source <> Self) and (Source is TC00838630) then begin
    with TC00838630(Source) do begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14 := F14;
    end;
    Result := True;
  end else
    Result := False;
end;
end.
