unit GB007102AC;
interface
type
TG = class(TObject)
  procedure dep_004C3960;
end;
TH = class(TObject)
  procedure dep_00706A80(V: Integer);
end;
TQ = class(TObject)
  Pad0: array[0..$148-$4-1] of Byte;
  F148: Integer;
end;
TR = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: Integer;
  FC: Integer;
end;
TV007102AC = class(TObject)
  Pad0: array[0..$50-$4-1] of Byte;
  F50: TQ;
  Pad1: array[0..$5C-$54-1] of Byte;
  F5C: TR;
  Pad2: array[0..$74-$60-1] of Byte;
  F74: Boolean;
  F78: AnsiString;
  Pad3: array[0..$164-$7C-1] of Byte;
  F164: Boolean;
  procedure dep_00717B14;
  procedure dep_00717B2C;
  procedure dep_007101E4(B: Boolean);
  procedure dep_00711178(const S: AnsiString);
  procedure dep_007160B8(A, B, C, D: Integer);
  procedure sub_007102AC;
end;
var dep_008FC160: ^Pointer;
function dep_00705944: TH;
implementation
procedure TG.dep_004C3960; begin end;
procedure TH.dep_00706A80(V: Integer); begin end;
function dep_00705944: TH; begin Result := nil; end;
procedure TV007102AC.dep_00717B14; begin end;
procedure TV007102AC.dep_00717B2C; begin end;
procedure TV007102AC.dep_007101E4(B: Boolean); begin end;
procedure TV007102AC.dep_00711178(const S: AnsiString); begin end;
procedure TV007102AC.dep_007160B8(A, B, C, D: Integer); begin end;
procedure TV007102AC.sub_007102AC;
var S: AnsiString; X, Y: Integer; B: Boolean;
begin
  dep_00717B14;
  S := F78;
  F164 := False;
  B := F74;
  X := F5C.F8;
  Y := F5C.FC;
  dep_007101E4(False);
  if dep_008FC160^ <> nil then TG(dep_008FC160^).dep_004C3960;
  dep_00711178(F78);
  dep_00705944.dep_00706A80(F50.F148);
  dep_007160B8(X, Y, 0, 0);
  dep_007101E4(B);
  F78 := S;
  dep_00717B2C;
end;
end.
