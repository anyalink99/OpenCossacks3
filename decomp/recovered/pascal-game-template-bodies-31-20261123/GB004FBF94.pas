unit GB004FBF94;
interface
type
TW004FBF94_0 = class;
TW004FBF94_1 = class;
TW004FBF94_0 = class(TObject)
  Pad0: array[0..253] of Byte;
  F102: Byte;
end;
TW004FBF94_1 = class(TObject)
  Pad0: array[0..231] of Byte;
  FEC: Integer;
  procedure dep_005022EC(P0: Integer; P1: TObject; P2: Integer);
  procedure dep_00501420(P0: Integer; P1: TObject; P2: Integer);
  procedure dep_004FFC78(P0: Integer; P1: TObject);
  procedure dep_004FF680(P0: Integer; P1: TObject);
end;
procedure sub_004FBF94(A: TW004FBF94_1; B: TW004FBF94_0; C: Boolean; S0: Byte);
implementation
procedure TW004FBF94_1.dep_005022EC(P0: Integer; P1: TObject; P2: Integer);
begin end;
procedure TW004FBF94_1.dep_00501420(P0: Integer; P1: TObject; P2: Integer);
begin end;
procedure TW004FBF94_1.dep_004FFC78(P0: Integer; P1: TObject);
begin end;
procedure TW004FBF94_1.dep_004FF680(P0: Integer; P1: TObject);
begin end;
procedure sub_004FBF94(A: TW004FBF94_1; B: TW004FBF94_0; C: Boolean; S0: Byte);
var L1: Byte;
begin
  L1 := B.F102;
  B.F102 := 0;
  A.FEC := -1;
  if S0 <> 0 then begin
if C then begin
A.dep_005022EC(0, B, 1);
end else begin
A.dep_00501420(0, B, 1);
end;
end;
  A.FEC := -1;
  if C then begin
A.dep_004FFC78(0, B);
end else begin
A.dep_004FF680(0, B);
end;
  B.F102 := 1;
  A.FEC := -1;
  if S0 <> 0 then begin
if C then begin
A.dep_005022EC(0, B, 1);
end else begin
A.dep_00501420(0, B, 1);
end;
end;
  A.FEC := -1;
  if C then begin
A.dep_004FFC78(0, B);
end else begin
A.dep_004FF680(0, B);
end;
  B.F102 := L1;
end;
end.
