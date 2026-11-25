unit GB0080A0A8;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TP0080A0A8 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(Source: TObject); virtual;
end;
TA44 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(Source: TObject); virtual;
end;
TWA0 = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Integer;
  F3C: Integer;
  procedure dep_004EF2AC(I: Integer);
  procedure dep_004EF2C0(I: Integer);
end;
TC0080973C = class(TP0080A0A8)
  Pad0: array[0..$44-5] of Byte;
  F44: TA44;
  Pad1: array[0..$A0-$48-1] of Byte;
  FA0: TWA0;
  Pad2: array[0..$A8-$A4-1] of Byte;
  FA8: AnsiString;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  FB8: Integer;
  FBC: Integer;
  FC0: Integer;
  FC4: Integer;
  FC8: Integer;
  FCC: Integer;
  FD0: Integer;
  FD4: Integer;
  FD8: Integer;
  FDC: Integer;
  FE0: Integer;
  FE4: Integer;
  FE8: Single;
  Pad3: array[0..$10C-$EC-1] of Byte;
  F10C: Integer;
  F110: Byte;
  F111: Byte;
  F112: Byte;
  F113: Byte;
  F114: Byte;
  Pad4: array[0..$11C-$115-1] of Byte;
  F11C: Byte;
  Pad5: array[0..2] of Byte;
  F120: TV4;
  Pad6: array[0..$138-$130-1] of Byte;
  F138: Integer;
  F13C: AnsiString;
  F140: AnsiString;
  F144: AnsiString;
  F148: AnsiString;
  function dep_0080A2D4: Single;
  procedure Assign(Source: TObject); override;
end;
implementation
procedure TP0080A0A8.V0; begin end;
procedure TP0080A0A8.V1; begin end;
procedure TP0080A0A8.Assign(Source: TObject); begin end;
procedure TA44.V0; begin end;
procedure TA44.V1; begin end;
procedure TA44.Assign(Source: TObject); begin end;
procedure TWA0.dep_004EF2AC(I: Integer); begin end;
procedure TWA0.dep_004EF2C0(I: Integer); begin end;
function TC0080973C.dep_0080A2D4: Single; begin Result := 0; end;
procedure TC0080973C.Assign(Source: TObject);
begin
  if Source is TC0080973C then
    with TC0080973C(Source) do
    begin
      Self.FC4 := FC4;
      Self.FC8 := FC8;
      Self.FCC := FCC;
      Self.FD0 := FD0;
      Self.FD4 := FD4;
      Self.FD8 := FD8;
      Self.FB8 := FB8;
      Self.FBC := FBC;
      Self.FC0 := FC0;
      Self.FDC := FDC;
      Self.FE0 := FE0;
      Self.FE4 := FE4;
      Self.FA0.dep_004EF2AC(FA0.F38);
      Self.FA0.dep_004EF2C0(FA0.F3C);
      Self.FAC := FAC;
      Self.F110 := F110;
      Self.F111 := F111;
      Self.F112 := F112;
      Self.F113 := F113;
      Self.F114 := F114;
      Self.F11C := F11C;
      Self.F10C := F10C;
      Self.FB0 := FB0;
      Self.FB4 := FB4;
      Self.FE8 := dep_0080A2D4;
      Self.FA8 := FA8;
      Self.F120 := F120;
      Self.F44.Assign(F44);
      Self.F138 := F138;
      Self.F13C := F13C;
      Self.F140 := F140;
      Self.F144 := F144;
      Self.F148 := F148;
    end
  else
    inherited Assign(Source);
end;
end.
