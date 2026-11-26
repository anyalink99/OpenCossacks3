unit GB00840270;
interface
type
TP8 = record A, B: Integer; end;
TC00837CB8 = class(TObject)
  F4: Integer;
  F8: Boolean;
  F9: Boolean;
  PadA: Word;
  FC, F14, F1C: TP8;
end;
TX = class(TObject)
  F4: Integer;
  F8: Boolean;
  F9: Boolean;
  PadA: Word;
  FC, F14, F1C: TP8;
  function sub_00840270(Source: TObject): Boolean;
end;
implementation
function TX.sub_00840270(Source: TObject): Boolean;
begin
  if (not F9) and (Source <> Self) and (Source is TC00837CB8) then
  begin
    with TC00837CB8(Source) do
    begin
      Self.FC := FC;
      Self.F14 := F14;
      Self.F1C := F1C;
    end;
    Result := True;
  end
  else
    Result := False;
end;
end.
