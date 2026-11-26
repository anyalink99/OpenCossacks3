unit GB004D0C00;
//keep ["TC004C88C0"]
interface
type
TQ = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(Source: TObject); virtual;
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TQ;
  F20: Integer;
  F24: Integer;
  F28: Byte;
  F29: Byte;
  procedure dep_00425698(Source: TObject);
  procedure sub_004D0C00(Source: TObject);
end;
TC004C88C0 = class(TX)
end;
implementation
procedure TQ.V0; begin end;
procedure TQ.V1; begin end;
procedure TQ.V2(Source: TObject); begin end;
procedure TX.dep_00425698(Source: TObject); begin end;
procedure TX.sub_004D0C00(Source: TObject);
begin
  if Source is TC004C88C0 then
    with TC004C88C0(Source) do begin
      Self.F1C.V2(F1C);
      Self.F20 := F20;
      Self.F24 := F24;
      Self.F28 := F28;
      Self.F29 := F29;
    end;
  dep_00425698(Source);
end;
end.
