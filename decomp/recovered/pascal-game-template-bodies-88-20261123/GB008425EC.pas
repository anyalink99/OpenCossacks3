unit GB008425EC;
//sym TC00838578.slot16
//keep ["TC00838578"]
interface
type
TR16 = record A, B, C, D: Integer; end;
TC00838578 = class(TObject)
  F4: Integer;
  F8: Byte;
  F9: Boolean;
  FC: TR16;
  F1C: TR16;
  F2C: Byte;
  F30, F34: Integer;
  F38: Byte;
  F3C, F40: Integer;
  F44: Byte;
  F48, F4C: Integer;
  function slot16(Source: TObject): Boolean;
end;
implementation
function TC00838578.slot16(Source: TObject): Boolean;
begin
  if (not F9) and (Source <> Self) and (Source is TC00838578) then begin
    with TC00838578(Source) do begin
      Self.FC := FC;
      Self.F1C := F1C;
      Self.F2C := F2C;
      Self.F30 := F30;
      Self.F34 := F34;
      Self.F38 := F38;
      Self.F3C := F3C;
      Self.F40 := F40;
      Self.F44 := F44;
      Self.F48 := F48;
      Self.F4C := F4C;
    end;
    Result := True;
  end else
    Result := False;
end;
end.
