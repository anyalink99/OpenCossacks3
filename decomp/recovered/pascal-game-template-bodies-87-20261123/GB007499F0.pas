unit GB007499F0;
//keep ["TC007489EC"]
interface
type
TQ = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(Source: TObject); virtual;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: TQ;
  Pad1: array[0..$30-$18-1] of Byte;
  F30: Byte;
  Pad2: array[0..2] of Byte;
  F34: Integer;
  F38: Byte;
  Pad3: array[0..2] of Byte;
  F3C: Integer;
  Pad4: array[0..$4C-$40-1] of Byte;
  F4C: AnsiString;
  F50: Integer;
  procedure sub_007499F0(Source: TObject);
end;
TC007489EC = class(TX)
end;
implementation
procedure TQ.V0; begin end;
procedure TQ.V1; begin end;
procedure TQ.V2(Source: TObject); begin end;
procedure TX.sub_007499F0(Source: TObject);
begin
  if Source is TC007489EC then
    with TC007489EC(Source) do begin
      Self.FC := FC;
      Self.F4C := F4C;
      Self.F10 := F10;
      Self.F30 := F30;
      Self.F34 := F34;
      Self.F38 := F38;
      Self.F14.V2(F14);
      Self.F50 := F50;
      Self.F3C := F3C;
    end;
end;
end.
