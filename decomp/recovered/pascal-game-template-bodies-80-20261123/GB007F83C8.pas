unit GB007F83C8;
interface
type
TM = record A: array[0..15] of Single; end;
TF = class(TObject)
  F4: Integer;
  F8: TM;
  procedure dep_00858D84;
end;
TS = class(TObject)
  Pad0: array[0..$10-4-1] of Byte;
  F10: TM;
  F50, F51: Boolean;
end;
TSrc = class(TObject)
  function dep_00859E74: Integer;
  function dep_00859E50(I: Integer): TS;
end;
TD00858E14 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TObject;
  constructor dep_00858E14;
  function dep_008590EC: TF;
end;
TD00858E14C = class of TD00858E14;
TX = class(TObject)
  Pad0: array[0..$4C-4-1] of Byte;
  F4C: TD00858E14;
  function dep_004CC5C8: TObject;
  procedure sub_007F83C8(Src: TSrc);
end;
var dep_00857D00: TD00858E14C;
implementation
procedure TF.dep_00858D84; begin end;
function TSrc.dep_00859E74: Integer; begin Result := 0; end;
function TSrc.dep_00859E50(I: Integer): TS; begin Result := nil; end;
constructor TD00858E14.dep_00858E14; begin end;
function TD00858E14.dep_008590EC: TF; begin Result := nil; end;
function TX.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TX.sub_007F83C8(Src: TSrc);
var F: TF; I: Integer;
begin
  if (F4C = nil) and (Src <> nil) then
  begin
    F4C := dep_00857D00.dep_00858E14;
    F4C.F8 := dep_004CC5C8;
    for I := 0 to Src.dep_00859E74 - 1 do
      if not Src.dep_00859E50(I).F50 then
      begin
        F := F4C.dep_008590EC;
        F.F4 := I;
        if Src.dep_00859E50(I).F51 then
          F.dep_00858D84
        else
          F.F8 := Src.dep_00859E50(I).F10;
      end;
  end;
end;
end.
