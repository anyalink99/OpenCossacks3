unit GB00868038;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TES = set of TE;
TV4 = record A, B, C, D: Integer; end;
PV4 = ^TV4;
TX = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TES;
  Pad1: array[0..$B0-$3D-1] of Byte;
  FB0: Integer;
  Pad2: array[0..$C4-$B4-1] of Byte;
  FC4: Boolean;
  FC5: Boolean;
  FC6: Boolean;
  Pad3: array[0..$D4-$C7-1] of Byte;
  FD4: TES;
  Pad4: array[0..2] of Byte;
  FD8: Single;
  FDC: Single;
  FE0: Boolean;
  Pad5: array[0..2] of Byte;
  FE4: TV4;
  FF4: Single;
  FF8: Single;
  Pad6: array[0..3] of Byte;
  F100: Boolean;
  F101: Boolean;
  procedure dep_004C96F4(B: Boolean);
  procedure dep_004CC3C0(B: Boolean);
  constructor Create;
end;
var dep_008FCE14: PV4;
implementation
procedure TX.dep_004C96F4(B: Boolean); begin end;
procedure TX.dep_004CC3C0(B: Boolean); begin end;
constructor TX.Create;
begin
  dep_004C96F4(False);
  dep_004CC3C0(True);
  F3C := F3C + [e0, e3];
  FC4 := True;
  FB0 := 0;
  FC5 := True;
  FC6 := False;
  FD4 := [e0];
  FD8 := 1;
  FDC := 1;
  FE0 := False;
  FE4 := dep_008FCE14^;
  FF4 := 1;
  FF8 := 1;
  F100 := False;
  F101 := False;
end;
end.
