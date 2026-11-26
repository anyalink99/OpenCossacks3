unit GB008C3EF0;
interface
type
{$A1}
TB = class(TObject)
  Pad: array[0..$18-4-1] of Byte;
  F18: Boolean;
end;
{$A8}
TA = class(TObject)
  F4: TB;
end;
TC = class(TObject)
  procedure dep_0048BA54(B: Boolean);
end;
TD = class(TObject)
  function dep_00864544: Boolean;
end;
{$A1}
TX = class(TObject)
  Pad: array[0..$4A0-4-1] of Byte;
  F4A0: TC;
  F4A4: TC;
  Pad2: array[0..$500-$4A8-1] of Byte;
  F500: Boolean;
  Pad3: array[0..2] of Byte;
  F504: TD;
  function dep_008C70D8: TA;
  procedure sub_008C3EF0;
end;
{$A8}
implementation
procedure TC.dep_0048BA54(B: Boolean); begin end;
function TD.dep_00864544: Boolean; begin Result := False; end;
function TX.dep_008C70D8: TA; begin Result := nil; end;
procedure TX.sub_008C3EF0;
begin
  if F504 <> nil then
  begin
    if dep_008C70D8 = nil then
      F4A0.dep_0048BA54(False)
    else
      F4A0.dep_0048BA54(dep_008C70D8.F4.F18);
    F4A4.dep_0048BA54(F500 or F504.dep_00864544);
    Exit;
  end;
  F4A0.dep_0048BA54(False);
  F4A4.dep_0048BA54(False);
end;
end.
