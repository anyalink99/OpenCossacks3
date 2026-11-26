unit GB0057B814;
interface
type
TEv = procedure(Sender: TObject) of object;
TS = set of 0..31;
TF = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TEv;
  Pad1: array[0..$50-$40-1] of Byte;
  F50: TS;
  procedure dep_004768D4(B: Byte);
  procedure dep_004765D8(B: Byte);
  procedure dep_0048BD40(W: Word);
  procedure dep_00476D50(B: Byte);
end;
TV = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: Boolean;
  Pad1: array[0..$5C-$59-1] of Byte;
  F5C: TF;
  Pad2: array[0..$D8-$60-1] of Byte;
  FD8: TEv;
  FE0: Boolean;
  Pad3: array[0..$E8-$E1-1] of Byte;
  FE8: Word;
  procedure dep_0057BBE8;
  procedure dep_0057B790(Sender: TObject);
  procedure SetForm(const Value: TF);
end;
implementation
procedure TF.dep_004768D4(B: Byte); begin end;
procedure TF.dep_004765D8(B: Byte); begin end;
procedure TF.dep_0048BD40(W: Word); begin end;
procedure TF.dep_00476D50(B: Byte); begin end;
procedure TV.dep_0057BBE8; begin end;
procedure TV.dep_0057B790(Sender: TObject); begin end;
procedure TV.SetForm(const Value: TF);
begin
  if F5C <> nil then begin
    F5C.F38 := FD8;
    FD8 := nil;
    if F58 and (Value <> F5C) then dep_0057BBE8;
  end;
  F5C := Value;
  if F5C <> nil then begin
    FD8 := F5C.F38;
    F5C.F38 := dep_0057B790;
    if FE0 then F5C.dep_004768D4(3) else F5C.dep_004768D4(0);
    F5C.dep_004765D8(0);
    F5C.dep_0048BD40(FE8);
    F5C.dep_00476D50(2);
    F5C.F50 := F5C.F50 - [4, 5, 17, 18] + [6];
  end;
end;
end.
