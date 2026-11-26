unit GB0059A0C8;
{$G+}
interface
uses GC0059A0C8;
type
TSet = set of (e0, e1, e2, e3, e4, e5, e6, e7);
TVec4 = record X, Y, Z, W: Single; end;
TE = class(TObject)
  procedure dep_004E9A90(const V: TRC);
end;
TD008772B4 = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TSet;
  Pad1: array[0..$A8-$3D-1] of Byte;
  FA8: TE;
  constructor dep_008772B4(AOwner: TObject);
end;
TD008772B4C = class of TD008772B4;
TD00890780 = class(TObject)
  constructor dep_00890780(AOwner: TObject);
  procedure dep_00890D00(const V: TVec3);
end;
TD00890780C = class of TD00890780;
TL = class(TObject)
  procedure dep_00890CD0(const V: TVec4);
  procedure dep_00890D34(I: Integer; S: Single);
end;
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TX = class(TP)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TSet;
  Pad1: array[0..$44-$3D-1] of Byte;
  F44: TL;
  F48: TL;
  Pad2: array[0..$A0-$4C-1] of Byte;
  FA0: Integer;
  FA4: TD008772B4;
  FA8, FAC: Integer;
  FB0, FB4: TD00890780;
  FB8, FBC, FC0, FC4, FC8, FCC, FD0, FD4: Single;
  FD8: TVec3;
  FE4: TVec3;
  Pad3: array[0..$F8-$F0-1] of Byte;
  FF8, FFC: TD00890780;
  Pad4: array[0..3] of Byte;
  F104: AnsiString;
  F108: Integer;
  procedure dep_0059B22C(B: Boolean);
  constructor Create(AOwner: TObject);
end;
function dep_004A2224(X, Y, Z: Single): TVec4;
var
  dep_008745AC: TD008772B4C;
  dep_00890314: TD00890780C;
implementation
procedure TE.dep_004E9A90(const V: TRC); begin end;
constructor TD008772B4.dep_008772B4(AOwner: TObject); begin end;
constructor TD00890780.dep_00890780(AOwner: TObject); begin end;
procedure TD00890780.dep_00890D00(const V: TVec3); begin end;
procedure TL.dep_00890CD0(const V: TVec4); begin end;
procedure TL.dep_00890D34(I: Integer; S: Single); begin end;
constructor TP.Create(AOwner: TObject); begin end;
procedure TX.dep_0059B22C(B: Boolean); begin end;
function dep_004A2224(X, Y, Z: Single): TVec4; begin end;
constructor TX.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FA0 := 0;
  F108 := 0;
  F104 := '';
  FA4 := dep_008745AC.dep_008772B4(Self);
  FA4.FA8.dep_004E9A90(dep_008F597C);
  FA4.F3C := [e0, e2, e3];
  FB0 := dep_00890314.dep_00890780(nil);
  FB0.dep_00890D00(dep_008F4A98);
  FB4 := dep_00890314.dep_00890780(nil);
  FB4.dep_00890D00(dep_008F4A98);
  FF8 := dep_00890314.dep_00890780(nil);
  FF8.dep_00890D00(dep_008F4A98);
  FFC := dep_00890314.dep_00890780(nil);
  FFC.dep_00890D00(dep_008F4A98);
  FD8 := dep_008F4A98;
  FE4 := dep_008F4A98;
  FA8 := 0;
  FAC := FA8;
  F48.dep_00890CD0(dep_004A2224(0, 0, 1));
  F44.dep_00890D34(1, 0);
  F3C := [e0, e2, e3];
  FB8 := 0.1;
  FBC := 0.3;
  FC0 := 0.05;
  FC4 := 0.05;
  FC8 := 0.05;
  FD0 := 0.05;
  FD4 := 0.05;
  FCC := 1;
  dep_0059B22C(True);
end;
end.
