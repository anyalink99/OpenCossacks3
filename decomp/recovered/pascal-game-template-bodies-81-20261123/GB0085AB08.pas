unit GB0085AB08;
interface
type
TF = class(TObject)
  procedure dep_004C0F6C;
end;
{$A1}
TS = class(TObject)
  F4: TF;
  Pad: array[0..$1D-8-1] of Byte;
  F1D: Boolean;
  Pad2: array[0..$31-$1E-1] of Byte;
  F31: Boolean;
end;
TX = class(TObject)
  Pad: array[0..$30-4-1] of Byte;
  F30: Boolean;
  Pad2: array[0..$80-$31-1] of Byte;
  F80: Boolean;
  function dep_0085ABF8: TS;
  procedure dep_004EB804(B: Boolean);
  procedure sub_0085AB08(Value: Boolean);
end;
{$A8}
implementation
procedure TF.dep_004C0F6C; begin end;
function TX.dep_0085ABF8: TS; begin Result := nil; end;
procedure TX.dep_004EB804(B: Boolean); begin end;
procedure TX.sub_0085AB08(Value: Boolean);
begin
  if dep_0085ABF8 <> nil then
  begin
    if dep_0085ABF8.F1D then
      dep_0085ABF8.F4.dep_004C0F6C;
    dep_0085ABF8.F31 := False;
  end;
  F80 := Value;
  if not F80 and F30 then
    dep_004EB804(False)
  else if F80 and not F30 then
    dep_004EB804(True);
end;
end.
