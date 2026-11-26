unit GB00590E00;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TC0058F8DC = class(TObject)
  procedure dep_0059094C;
end;
TV00590E00 = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: Boolean;
  FA4: Single;
  FA8: Single;
  FAC: Single;
  FB0: Single;
  Pad1: array[0..$D0-$B4-1] of Byte;
  FD0: TVec4;
  FE0: procedure of object;
  Pad2: array[0..$72C-$E8-1] of Byte;
  F72C: array[0..9] of Word;
  F740: array[0..9] of Single;
  procedure V00; virtual; procedure V01; virtual; procedure V02; virtual; procedure V03; virtual;
  procedure V04; virtual; procedure V05; virtual; procedure V06; virtual; procedure V07; virtual;
  procedure V08; virtual; procedure V09; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual;
  procedure V14(B: Boolean); virtual;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TObject;
  procedure dep_004CC3B4(B: Boolean);
  procedure dep_00591904;
  procedure sub_00590E00;
end;
procedure dep_004A225C(var V: TVec4; A, B, C, D: Single);
implementation
procedure TC0058F8DC.dep_0059094C; begin end;
procedure TV00590E00.V00; begin end; procedure TV00590E00.V01; begin end; procedure TV00590E00.V02; begin end; procedure TV00590E00.V03; begin end;
procedure TV00590E00.V04; begin end; procedure TV00590E00.V05; begin end; procedure TV00590E00.V06; begin end; procedure TV00590E00.V07; begin end;
procedure TV00590E00.V08; begin end; procedure TV00590E00.V09; begin end; procedure TV00590E00.V10; begin end; procedure TV00590E00.V11; begin end;
procedure TV00590E00.V12; begin end; procedure TV00590E00.V13; begin end;
procedure TV00590E00.V14(B: Boolean); begin end;
function TV00590E00.dep_004C9D90: Integer; begin Result := 0; end;
function TV00590E00.dep_004C9D70(I: Integer): TObject; begin Result := nil; end;
procedure TV00590E00.dep_004CC3B4(B: Boolean); begin end;
procedure TV00590E00.dep_00591904; begin end;
procedure dep_004A225C(var V: TVec4; A, B, C, D: Single); begin end;
procedure TV00590E00.sub_00590E00;
var I: Integer;
begin
  V14(True);
  FA0 := True;
  FA4 := 700;
  FA8 := 100;
  FAC := 0.004;
  FB0 := 100;
  FE0 := nil;
  dep_004A225C(FD0, 1, 1, 1, 1);
  for I := 0 to 9 do
  begin
    F72C[I] := 10;
    F740[I] := 3;
  end;
  for I := 0 to dep_004C9D90 - 1 do
    if dep_004C9D70(I) is TC0058F8DC then
      TC0058F8DC(dep_004C9D70(I)).dep_0059094C;
  dep_004CC3B4(True);
  dep_00591904;
end;
end.
