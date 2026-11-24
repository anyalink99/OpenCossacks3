unit GB0082AF2C;
interface
type
TV0082AF2C = class;
TW0082AF2C_1 = class;
TV0082AF2C = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: Integer;
  Pad1: array[0..7] of Byte;
  F70: Integer;
  Pad2: array[0..7] of Byte;
  F7C: Integer;
  Pad3: array[0..7] of Byte;
  F88: Integer;
  Pad4: array[0..7] of Byte;
  F94: Integer;
  Pad5: array[0..7] of Byte;
  FA0: Integer;
  Pad6: array[0..7] of Byte;
  FAC: Integer;
  Pad7: array[0..7] of Byte;
  FB8: Integer;
  Pad8: array[0..103] of Byte;
  F124: TW0082AF2C_1;
  procedure dep_0082AF0C(var P0);
  procedure sub_0082AF2C;
end;
TW0082AF2C_1 = class(TObject)
  procedure dep_004A96C4;
  procedure dep_0082AA94(var P0);
end;
procedure dep_004A21B4(var P0; var P1);
function dep_0082A7B4(var P0; var P1; var P2; var P3): Boolean;
implementation
procedure TV0082AF2C.dep_0082AF0C(var P0);
begin end;
procedure TW0082AF2C_1.dep_004A96C4;
begin end;
procedure TW0082AF2C_1.dep_0082AA94(var P0);
begin end;
procedure dep_004A21B4(var P0; var P1);
begin end;
function dep_0082A7B4(var P0; var P1; var P2; var P3): Boolean;
begin Result := False; end;
procedure TV0082AF2C.sub_0082AF2C;
var S0: array[0..15] of Byte; S10: array[0..11] of Byte; S1C: array[0..11] of Byte; S28: array[0..11] of Byte;
begin
  F124.dep_004A96C4;
  dep_0082AF0C(S0);
  dep_004A21B4(S10, F64);
  dep_004A21B4(S1C, F94);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F124.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, F70);
  dep_004A21B4(S1C, FA0);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F124.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, F7C);
  dep_004A21B4(S1C, FAC);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F124.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, F88);
  dep_004A21B4(S1C, FB8);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F124.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, F64);
  dep_004A21B4(S1C, F70);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F124.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, F70);
  dep_004A21B4(S1C, F7C);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F124.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, F7C);
  dep_004A21B4(S1C, F88);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F124.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, F88);
  dep_004A21B4(S1C, F64);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F124.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, F94);
  dep_004A21B4(S1C, FA0);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F124.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, FA0);
  dep_004A21B4(S1C, FAC);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F124.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, FAC);
  dep_004A21B4(S1C, FB8);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F124.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, FB8);
  dep_004A21B4(S1C, F94);
  if not dep_0082A7B4(S10, S1C, S0, S28) then Exit;
  F124.dep_0082AA94(S28);
end;
end.
