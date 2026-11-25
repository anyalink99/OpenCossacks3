unit GB0084F2C4;
{$G+}
interface
uses GC0084F2C4;
type
TS8 = set of 0..7;
TVec4 = record X, Y, Z, W: Single; end;
TD48 = class(TObject)
  procedure dep_00890C10(A, B, C: Single);
end;
TP = class(TObject)
  constructor Create(AOwner: TObject);
  procedure dep_004CC3C0(B: Boolean);
end;
TV0084F2C4 = class(TP)
  Pad0: array[0..$3C-$4-1] of Byte;
  F3C: TS8;
  Pad1: array[0..$48-$3D-1] of Byte;
  F48: TD48;
  Pad2: array[0..$A0-$4C-1] of Byte;
  FA0: Boolean;
  FA4: Integer;
  FA8: TVec4;
  FB8: TVec4;
  FC8: TVec4;
  FD8: TVec4;
  FE8: AnsiString;
  FEC: Integer;
  FF0: AnsiString;
  FF4: TObject;
  FF8: AnsiString;
  FFC: Integer;
  constructor Create(AOwner: TObject);
end;
procedure dep_004A225C(var R: TVec4; X, Y, Z, W: Single);
procedure dep_004A227C(var R: TVec4; const A: TVec3; W: Single);
implementation
procedure dep_004A227C(var R: TVec4; const A: TVec3; W: Single); begin end;
procedure dep_004A225C(var R: TVec4; X, Y, Z, W: Single); begin end;
procedure TD48.dep_00890C10(A, B, C: Single); begin end;
constructor TP.Create(AOwner: TObject); begin end;
procedure TP.dep_004CC3C0(B: Boolean); begin end;
constructor TV0084F2C4.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FF4 := AOwner;
  FF8 := '';
  FA0 := False;
  FFC := 0;
  FF0 := '';
  dep_004A227C(FC8, dep_008F4A98, 0);
  dep_004A225C(FA8, 1, 1, 1, 0);
  dep_004A225C(FB8, 0, 0, 0, 0);
  dep_004A227C(FD8, dep_008F4A98, 0);
  F48.dep_00890C10(0, 0, 1);
  F3C := [0, 3];
  dep_004CC3C0(True);
  FE8 := '';
  FA4 := 0;
end;
end.
