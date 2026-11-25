//binds {"GB0058CE08.TP0058CE08.Create": 5041044}
unit GB0058CE08;
{$G+}
interface
uses GC0058CE08;
type
TS = set of 0..7;
TP0058CE08 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TD0058C1E0 = class(TObject) constructor dep_0058C1E0; end; TD0058C1E0C = class of TD0058C1E0;
TD0058B2D8 = class(TObject) constructor dep_0058B2D8; end; TD0058B2D8C = class of TD0058B2D8;
TD004F0DF4 = class(TObject) constructor dep_004F0DF4(AOwner: TObject); end; TD004F0DF4C = class of TD004F0DF4;
TD00890780 = class(TObject)
  constructor dep_00890780(AOwner: TObject);
  procedure dep_00890D00(const R: TR0058CE08);
end; TD00890780C = class of TD00890780;
TW1 = class(TObject)
  procedure dep_004EF2AC(O: TObject);
end;
TV0058CE08 = class(TP0058CE08)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TS;
  Pad1: array[0..$A0-$3D-1] of Byte;
  FA0: TW1;
  Pad2: array[0..$B0-$A4-1] of Byte;
  FB0: Boolean;
  FB1: Boolean;
  FB4: TD0058C1E0;
  FB8: TD0058C1E0;
  FBC: Pointer;
  FC0: Pointer;
  FC4: TD0058B2D8;
  FC8: AnsiString;
  FCC: AnsiString;
  FD0: TD00890780;
  FD4: Pointer;
  FD8: Pointer;
  FDC: Boolean;
  FE0: Pointer;
  FE4: Pointer;
  FE8: Pointer;
  procedure dep_004CED44(B: Boolean);
  constructor Create(AOwner: TObject);
end;
var dep_0058BC48: TD0058C1E0C; dep_0058AE98: TD0058B2D8C; dep_004E9064: TD004F0DF4C; dep_00890314: TD00890780C;
implementation
constructor TP0058CE08.Create(AOwner: TObject);
begin end;
constructor TD0058C1E0.dep_0058C1E0; begin end;
constructor TD0058B2D8.dep_0058B2D8; begin end;
constructor TD004F0DF4.dep_004F0DF4(AOwner: TObject); begin end;
constructor TD00890780.dep_00890780(AOwner: TObject); begin end;
procedure TD00890780.dep_00890D00(const R: TR0058CE08); begin end;
procedure TW1.dep_004EF2AC(O: TObject); begin end;
procedure TV0058CE08.dep_004CED44(B: Boolean); begin end;
constructor TV0058CE08.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  dep_004CED44(True);
  F3C := F3C + [0, 3];
  FB0 := False;
  FB1 := False;
  FBC := nil;
  FC0 := nil;
  FB4 := dep_0058BC48.dep_0058C1E0;
  FB8 := dep_0058BC48.dep_0058C1E0;
  FC4 := dep_0058AE98.dep_0058B2D8;
  FC8 := '';
  FCC := '';
  FA0.dep_004EF2AC(dep_004E9064.dep_004F0DF4(nil));
  FD0 := dep_00890314.dep_00890780(nil);
  FD0.dep_00890D00(dep_008F4A8C);
  FD4 := nil;
  FD8 := nil;
  FDC := False;
  FE0 := nil;
  FE4 := nil;
  FE8 := nil;
end;
end.
