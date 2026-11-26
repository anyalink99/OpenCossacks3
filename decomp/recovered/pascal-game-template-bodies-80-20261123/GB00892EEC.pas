unit GB00892EEC;
interface
type
T1C = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: AnsiString;
end;
TF = class(TObject)
  F4: Integer;
  F8: Int64;
  procedure dep_0089489C(const S: AnsiString);
end;
TX = class(TObject)
  F4: AnsiString;
  F8: Int64;
  F10: TF;
  F14: Integer;
  F18: Integer;
  F1C: T1C;
  procedure dep_00893048;
  procedure dep_00893024;
  procedure sub_00892EEC;
end;
function dep_004A1708(const S: AnsiString): Boolean;
implementation
procedure TF.dep_0089489C(const S: AnsiString); begin end;
procedure TX.dep_00893048; begin end;
procedure TX.dep_00893024; begin end;
function dep_004A1708(const S: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_00892EEC;
begin
  if dep_004A1708(F4 + '\' + F1C.F20) then begin
    dep_00893048;
    F10.dep_0089489C(F4 + '\' + F1C.F20);
    F8 := F10.F8;
  end else
    dep_00893024;
end;
end.
