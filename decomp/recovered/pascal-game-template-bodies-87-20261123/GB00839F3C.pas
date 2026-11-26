unit GB00839F3C;
//keep ["TC00836F34"]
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
  function sub_00839F3C(Source: TObject): Boolean;
end;
TC00836F34 = class(TX)
end;
implementation
function TX.sub_00839F3C(Source: TObject): Boolean;
begin
  if not F9 and (Source <> Self) and (Source is TC00836F34) then begin
    with TC00836F34(Source) do begin
      Self.FC := FC;
      Self.F10 := F10;
    end;
    Result := True;
  end else
    Result := False;
end;
end.
