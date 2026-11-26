unit GB008447FC;
//keep ["TC00838A48"]
interface
type
TA = class(TObject)
  procedure V0; virtual; procedure V1; virtual;
  procedure V2(Src: TObject); virtual;
end;
TC00838A48 = class(TObject) public
  F4: Integer; F8: Byte; F9: Boolean; FA, FB: Byte; FC: Byte; FD, FE, FF: Byte; F10, F14: Integer; F18, F19: Byte; F1A, F1B: Byte;
  F1C: Integer; F20: TA; F24, F28: AnsiString; F2C: TA;
  function sub_008447FC(Src: TObject): Boolean;
end;
implementation
procedure TA.V0; begin end;
procedure TA.V1; begin end;
procedure TA.V2(Src: TObject); begin end;
function TC00838A48.sub_008447FC(Src: TObject): Boolean;
begin
  if not F9 and (Src <> Self) and (Src is TC00838A48) then begin
    with TC00838A48(Src) do begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14 := F14;
      Self.F18 := F18;
      Self.F19 := F19;
      Self.F1C := F1C;
      Self.F20.V2(F20);
      Self.F24 := F24;
      Self.F28 := F28;
      Self.F2C.V2(F2C);
    end;
    Result := True;
  end else Result := False;
end;
end.
