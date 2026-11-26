unit GB0083A318;
interface
type
TV = class(TObject)
  procedure v00; virtual;
  procedure v04; virtual;
  procedure dep_08(Src: TV); virtual;
end;
TC00837038 = class(TObject)
  F4: Integer;
  F8: Byte;
  F9: Boolean;
  Pad0: array[0..1] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: TV;
  function sub_0083A318(Src: TObject): Boolean;
end;
implementation
procedure TV.v00; begin end;
procedure TV.v04; begin end;
procedure TV.dep_08(Src: TV); begin end;
function TC00837038.sub_0083A318(Src: TObject): Boolean;
begin
  if not F9 and (Src <> Self) and (Src is TC00837038) then begin
    with TC00837038(Src) do begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14.dep_08(F14);
    end;
    Result := True;
  end else
    Result := False;
end;
end.
