unit GB008F0918;
interface
type
T30 = class(TObject)
  Pad: array[0..$66-4-1] of Byte;
  F66: Boolean;
  Pad1: array[0..$F8-$67-1] of Byte;
  FF8: Integer;
  procedure dep_0057B2CC;
end;
T54 = class(TObject)
  Pad: array[0..$30-4-1] of Byte;
  F30: T30;
  function dep_0057C964: Byte;
end;
T6C = class(TObject)
  Pad: array[0..$1C-4-1] of Byte;
  F1C: Boolean;
  function dep_005B72C0: Boolean;
end;
TG = class(TObject)
  Pad: array[0..$54-4-1] of Byte;
  F54: T54;
  Pad1: array[0..$6C-$58-1] of Byte;
  F6C: T6C;
  Pad2: array[0..$74-$70-1] of Byte;
  F74: Byte;
  procedure dep_00717840;
  procedure dep_007179A4(B: Boolean);
end;
TMainForm = class(TObject)
  Pad: array[0..$2FC-4-1] of Byte;
  F2FC: TG;
  F300: Integer;
  F304: Boolean;
  Pad1: array[0..$30C-$305-1] of Byte;
  F30C: Pointer;
  function dep_00492324: Integer;
  procedure dep_0048B2C8(B: Boolean);
  procedure dep_0048B2EC(B: Boolean);
  procedure dep_008F07E4;
  procedure ApplicationEventsDeactivate(Sender: TObject);
end;
function dep_00408E5C(H: Integer; C: Integer): LongBool; stdcall;
implementation
procedure T30.dep_0057B2CC; begin end;
function T54.dep_0057C964: Byte; begin Result := 0; end;
function T6C.dep_005B72C0: Boolean; begin Result := False; end;
procedure TG.dep_00717840; begin end;
procedure TG.dep_007179A4(B: Boolean); begin end;
function TMainForm.dep_00492324: Integer; begin Result := 0; end;
procedure TMainForm.dep_0048B2C8(B: Boolean); begin end;
procedure TMainForm.dep_0048B2EC(B: Boolean); begin end;
procedure TMainForm.dep_008F07E4; begin end;
function dep_00408E5C(H: Integer; C: Integer): LongBool; stdcall; begin Result := False; end;
procedure TMainForm.ApplicationEventsDeactivate(Sender: TObject);
var S: T6C;
begin
  if (F2FC <> nil) and (F2FC.F54 <> nil) and (F2FC.F74 = 2) and (F30C = nil) and not F304 then
  begin
    F304 := True;
    S := F2FC.F6C;
    if not S.F1C and not S.dep_005B72C0 then
      F2FC.dep_00717840
    else
      F2FC.dep_007179A4(False);
    if F2FC.F54.dep_0057C964 = 2 then
    begin
      F300 := F2FC.F54.F30.FF8;
      if F2FC.F54.F30.F66 then F2FC.F54.F30.dep_0057B2CC;
      dep_00408E5C(dep_00492324, 6);
      dep_0048B2C8(False);
      dep_0048B2EC(False);
    end;
    F304 := False;
    dep_008F07E4;
  end;
end;
end.
