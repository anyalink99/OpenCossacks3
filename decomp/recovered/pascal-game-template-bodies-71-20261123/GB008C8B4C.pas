unit GB008C8B4C;
interface
type
TW3 = class(TObject)
  procedure dep_0048332C(B: Boolean);
end;
TW2 = class(TObject)
  function dep_008B3650: Boolean;
  function dep_008B3678: Boolean;
  function dep_008AC210: Boolean;
  function dep_008B36A0: Boolean;
end;
TW1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW2;
end;
TV008C8B4C = class(TObject)
  Pad0: array[0..1203] of Byte;
  F4B8: TW3;
  F4BC: TW3;
  F4C0: TW3;
  F4C4: TW3;
  F4C8: TW3;
  F4CC: TW3;
  F4D0: TW3;
  F4D4: TW3;
  function dep_008C70D8: TW1;
  procedure sub_008C8B4C(Sender: TObject);
end;
implementation
procedure TW3.dep_0048332C(B: Boolean); begin end;
function TW2.dep_008B3650: Boolean; begin Result := False; end;
function TW2.dep_008B3678: Boolean; begin Result := False; end;
function TW2.dep_008AC210: Boolean; begin Result := False; end;
function TW2.dep_008B36A0: Boolean; begin Result := False; end;
function TV008C8B4C.dep_008C70D8: TW1; begin Result := nil; end;
procedure TV008C8B4C.sub_008C8B4C(Sender: TObject);
begin
  if dep_008C70D8 <> nil then begin
    F4B8.dep_0048332C(dep_008C70D8.F8.dep_008B3650);
    F4BC.dep_0048332C(dep_008C70D8.F8.dep_008B3678);
    F4C4.dep_0048332C(dep_008C70D8.F8.dep_008AC210);
    F4C8.dep_0048332C(dep_008C70D8.F8.dep_008AC210);
    F4CC.dep_0048332C(dep_008C70D8.F8.dep_008B36A0);
    F4D0.dep_0048332C(dep_008C70D8.F8.dep_008AC210);
    F4D4.dep_0048332C(True);
  end else begin
    F4B8.dep_0048332C(False);
    F4BC.dep_0048332C(False);
    F4C4.dep_0048332C(False);
    F4C8.dep_0048332C(False);
    F4CC.dep_0048332C(False);
    F4D0.dep_0048332C(False);
    F4D4.dep_0048332C(False);
  end;
end;
end.
