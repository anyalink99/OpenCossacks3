unit GB007E9D58;
interface
type
TC007E68DC = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: AnsiString;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  procedure dep_00425C8C(Source: TObject);
  procedure Assign(Source: TObject);
end;
implementation
procedure TC007E68DC.dep_00425C8C(Source: TObject); begin end;
procedure TC007E68DC.Assign(Source: TObject);
begin
  if Source is TC007E68DC then begin
    with TC007E68DC(Source) do begin
      Self.F18 := F18;
      Self.F20 := F20;
      Self.F24 := F24;
      Self.F28 := F28;
    end;
    dep_00425C8C(Source);
  end;
end;
end.
