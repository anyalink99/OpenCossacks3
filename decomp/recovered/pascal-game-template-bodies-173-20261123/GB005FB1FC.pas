unit GB005FB1FC;
interface
type
TC = class(TObject)
  procedure dep_0048BB64(const Value: AnsiString);
  procedure dep_0048BA54(Value: Boolean);
  property Caption: AnsiString write dep_0048BB64;
  property Visible: Boolean write dep_0048BA54;
end;
TF = class(TObject)
  Pad0: array[0..$2FC-5] of Byte;
  F2FC: TC;
  F300: TC;
end;
function dep_005FACE0: TF;
procedure sub_005FB1FC(const S1, S2: AnsiString); stdcall;
implementation
procedure TC.dep_0048BB64(const Value: AnsiString); begin end;
procedure TC.dep_0048BA54(Value: Boolean); begin end;
function dep_005FACE0: TF; begin Result := nil; end;
procedure sub_005FB1FC(const S1, S2: AnsiString); stdcall;
begin
  dep_005FACE0.F2FC.Caption := S1;
  dep_005FACE0.F2FC.Visible := S1 <> '';
  dep_005FACE0.F300.Caption := S2;
  dep_005FACE0.F300.Visible := S1 <> '';
end;
end.
