//binds {"GB00809EF8.TP00809EF8.Create": 5034000}
unit GB00809EF8;
{$G+}
interface
uses GC00809EF8;
type
TS = set of 0..7;
TD00541DF8 = class(TObject)
  constructor dep_00541DF8(AOwner: TObject);
end;
TD00541DF8C = class of TD00541DF8;
TW44 = class(TObject)
  procedure dep_00890D00(const V: TQ3);
end;
TP00809EF8 = class(TObject)
  constructor Create;
end;
TV00809EF8 = class(TP00809EF8)
  Pad0: array[0..$37] of Byte;
  F3C: TS;
  Pad1: array[0..6] of Byte;
  F44: TW44;
  Pad2: array[0..$5F] of Byte;
  FA8: AnsiString;
  Pad3: array[0..3] of Byte;
  FB0: Single;
  FB4: Single;
  FB8: Single;
  FBC: Single;
  Pad4: array[0..3] of Byte;
  FC4: Single;
  FC8: Single;
  Pad5: array[0..3] of Byte;
  FD0: Single;
  FD4: Single;
  Pad6: array[0..$F] of Byte;
  FE8: Single;
  Pad7: array[0..$1F] of Byte;
  F10C: Single;
  F110: Boolean;
  F111: Boolean;
  F112: Boolean;
  F113: Boolean;
  F114: Boolean;
  Pad8: array[0..2] of Byte;
  F118: Single;
  F11C: Boolean;
  Pad9: array[0..2] of Byte;
  F120: TQ;
  F130: TD00541DF8;
  F134: TD00541DF8;
  Pad10: array[0..3] of Byte;
  F13C: AnsiString;
  F140: AnsiString;
  F144: AnsiString;
  F148: AnsiString;
  F14C: Integer;
  constructor Create;
end;
var dep_00541868: TD00541DF8C;
implementation
constructor TD00541DF8.dep_00541DF8(AOwner: TObject); begin end;
procedure TW44.dep_00890D00(const V: TQ3); begin end;
constructor TP00809EF8.Create; begin end;
constructor TV00809EF8.Create;
begin
  F110 := False;
  F111 := False;
  F112 := False;
  F113 := False;
  F114 := False;
  inherited Create;
  F130 := dep_00541868.dep_00541DF8(nil);
  F134 := dep_00541868.dep_00541DF8(nil);
  F10C := 0.1;
  FB0 := 4;
  FB4 := 4;
  F44.dep_00890D00(dep_008F4A98);
  FB8 := 0;
  FBC := 0;
  FC4 := 1;
  FC8 := 1;
  FD0 := 1;
  FD4 := 1;
  FE8 := 0;
  F118 := 0.1;
  F120 := dep_008F595C;
  F3C := F3C + [0];
  F11C := False;
  FA8 := '';
  F13C := '';
  F140 := '';
  F144 := '';
  F148 := '';
  F14C := 0;
end;
end.
