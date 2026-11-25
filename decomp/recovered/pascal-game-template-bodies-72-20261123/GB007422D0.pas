unit GB007422D0;
interface
type
TR36 = record A, B, C, D: Single; E: array[0..4] of Integer; end;
TD005A2438 = class(TObject) class procedure dep_005A2438; end; TD005A2438C = class of TD005A2438;
TW7406 = class(TObject) procedure dep_007703D4; end;
TW7408 = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: Integer;
end;
TCam = class(TObject)
  Pad0: array[0..$1F0-5] of Byte;
  F1F0: TR36;
  Pad1: array[0..$31C-$214-1] of Byte;
  F31C: Boolean;
  Pad2: array[0..$330-$31D-1] of Byte;
  F330: TObject;
  Pad3: array[0..$34C-$334-1] of Byte;
  F34C: Boolean;
  Pad4: array[0..$364-$34D-1] of Byte;
  F364: Boolean;
  procedure dep_007AEF44(O: TObject);
  procedure dep_007AB648(const R: TR36);
  procedure dep_007AC124(B: Boolean);
  procedure dep_007AD7E0;
end;
TMap = class(TObject)
  Pad0: array[0..$D4-5] of Byte;
  FD4: Integer;
  FD8: Integer;
end;
TW4 = class(TObject)
  function dep_00710280: TCam;
  function dep_007101F8: TMap;
end;
TItem = class(TObject)
  Pad0: array[0..$C9-5] of Byte;
  FC9: Boolean;
end;
TL30 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_007C00F0(I: Integer): TItem;
end;
TW108 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TL30;
end;
TD0079AD10 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TW108;
  Pad1: array[0..$40-$14-1] of Byte;
  F40: Boolean;
  constructor dep_0079AD10(AOwner: TW108);
end; TD0079AD10C = class of TD0079AD10;
TWF0 = class(TObject)
  procedure V0; virtual;
  procedure V1(O: TItem); virtual;
end;
TV007422D0 = class(TObject)
  F4: TW4;
  Pad0: array[0..$F0-9] of Byte;
  FF0: TWF0;
  Pad1: array[0..$108-$F4-1] of Byte;
  F108: TW108;
  Pad2: array[0..$118-$10C-1] of Byte;
  F118: Boolean;
  F119: Boolean;
  Pad3: array[0..$120-$11A-1] of Byte;
  F120: Integer;
  Pad4: array[0..$130-$124-1] of Byte;
  F130: TD0079AD10;
  Pad5: array[0..1] of Byte;
  F136: Boolean;
  function dep_007406D0: TW7406;
  function dep_00740868: TW7408;
  procedure dep_00741C90;
  procedure Init;
end;
var dep_005A2184: TD005A2438C; dep_0079135C: TD0079AD10C;
implementation
class procedure TD005A2438.dep_005A2438; begin end;
procedure TW7406.dep_007703D4; begin end;
procedure TCam.dep_007AEF44(O: TObject); begin end;
procedure TCam.dep_007AB648(const R: TR36); begin end;
procedure TCam.dep_007AC124(B: Boolean); begin end;
procedure TCam.dep_007AD7E0; begin end;
function TW4.dep_00710280: TCam; begin Result := nil; end;
function TW4.dep_007101F8: TMap; begin Result := nil; end;
function TL30.dep_00425DDC: Integer; begin Result := 0; end;
function TL30.dep_007C00F0(I: Integer): TItem; begin Result := nil; end;
constructor TD0079AD10.dep_0079AD10(AOwner: TW108); begin end;
procedure TWF0.V0; begin end;
procedure TWF0.V1(O: TItem); begin end;
function TV007422D0.dep_007406D0: TW7406; begin Result := nil; end;
function TV007422D0.dep_00740868: TW7408; begin Result := nil; end;
procedure TV007422D0.dep_00741C90; begin end;
procedure TV007422D0.Init;
var R: TR36; P: TCam; I: Integer;
begin
  F136 := True;
  dep_005A2184.dep_005A2438;
  dep_007406D0.dep_007703D4;
  F120 := dep_00740868.F74;
  F119 := False;
  P := F4.dep_00710280;
  if P <> nil then begin
    P.dep_007AEF44(nil);
    R := P.F1F0;
    R.A := -(F4.dep_007101F8.FD4 / 2 - 1);
    R.B := F4.dep_007101F8.FD4 / 2 - 1;
    R.C := -(F4.dep_007101F8.FD8 / 2 - 1);
    R.D := F4.dep_007101F8.FD8 / 2 - 1;
    P.dep_007AB648(R);
    P.dep_007AC124(True);
  end;
  if (F130 = nil) or (F130.F10 <> F108) then begin
    F130.Free;
    F130 := dep_0079135C.dep_0079AD10(F108);
    F130.F40 := True;
  end;
  F118 := True;
  if F108 <> nil then
    for I := 0 to F108.F30.dep_00425DDC - 1 do
      if F108.F30.dep_007C00F0(I).FC9 then FF0.V1(F108.F30.dep_007C00F0(I));
  F118 := False;
  dep_00741C90;
  F4.dep_00710280.F330 := F108;
  with F4.dep_00710280 do begin
    F34C := True;
    F364 := True;
    if F31C then dep_007AD7E0;
  end;
end;
end.
