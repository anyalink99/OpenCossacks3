//keep ["TC00837F70"]
unit GB00841178;
interface
type
TD008958C4 = class(TObject)
  constructor dep_008958C4(AOwner: TObject);
  procedure dep_00895878;
  procedure dep_00898270(Src: TD008958C4; B: Boolean);
end;
TD008958C4C = class of TD008958C4;
TC00837F70 = class(TObject)
  Pad0: array[0..4] of Byte;
  F9: Boolean;
  Pad1: array[0..1] of Byte;
  FC: Integer;
  F10: AnsiString;
  F14: AnsiString;
  F18: AnsiString;
  F1C: TD008958C4;
  F20: AnsiString;
  F24: TD008958C4;
  F28: Byte;
  F29: Byte;
  Pad2: array[0..1] of Byte;
  F2C: TD008958C4;
  F30: TD008958C4;
  F34: TObject;
  F38: AnsiString;
  function sub_00841178(Source: TObject): Boolean;
end;
var dep_00894DBC: TD008958C4C;
implementation
constructor TD008958C4.dep_008958C4(AOwner: TObject); begin end;
procedure TD008958C4.dep_00895878; begin end;
procedure TD008958C4.dep_00898270(Src: TD008958C4; B: Boolean); begin end;
function TC00837F70.sub_00841178(Source: TObject): Boolean;
begin
  if (not F9) and (Source <> Self) and (Source is TC00837F70) then begin
    with TC00837F70(Source) do begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14 := F14;
      Self.F18 := F18;
      Self.F1C.dep_00895878;
      Self.F1C.dep_00898270(F1C, True);
      Self.F20 := F20;
      Self.F24.dep_00895878;
      Self.F24.dep_00898270(F24, True);
      Self.F28 := F28;
      Self.F29 := F29;
      if Self.F2C <> nil then Self.F2C.Free;
      Self.F2C := nil;
      if F2C <> nil then begin
        Self.F2C := dep_00894DBC.dep_008958C4(nil);
        Self.F2C.dep_00898270(F2C, True);
      end;
      if Self.F30 <> nil then Self.F30.Free;
      Self.F30 := nil;
      if F30 <> nil then begin
        Self.F30 := dep_00894DBC.dep_008958C4(nil);
        Self.F30.dep_00898270(F30, True);
      end;
      if Self.F34 <> nil then begin
        Self.F34.Free;
        Self.F34 := nil;
      end;
      Self.F38 := F38;
    end;
    Result := True;
  end else
    Result := False;
end;
end.
