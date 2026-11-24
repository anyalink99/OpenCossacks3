unit GB0082B1F0;
interface
type
TV0082B1F0 = class;
TW0082B1F0_1 = class;
TV0082B1F0 = class(TObject)
  Pad0: array[0..191] of Byte;
  FC4: Integer;
  Pad1: array[0..7] of Byte;
  FD0: Integer;
  Pad2: array[0..7] of Byte;
  FDC: Integer;
  Pad3: array[0..7] of Byte;
  FE8: Integer;
  Pad4: array[0..7] of Byte;
  FF4: Integer;
  Pad5: array[0..7] of Byte;
  F100: Integer;
  Pad6: array[0..7] of Byte;
  F10C: Integer;
  Pad7: array[0..7] of Byte;
  F118: Integer;
  Pad8: array[0..11] of Byte;
  F128: TW0082B1F0_1;
  procedure dep_0082AF0C(var P0);
  procedure sub_0082B1F0;
end;
TW0082B1F0_1 = class(TObject)
  procedure dep_004A96C4;
  procedure dep_0082AA94(var P0);
end;
procedure dep_004A21B4(var P0; var P1);
function dep_0082A7B4(var P0; var P1; var P2; var P3): Boolean;
implementation
procedure TV0082B1F0.dep_0082AF0C(var P0);
begin end;
procedure TW0082B1F0_1.dep_004A96C4;
begin end;
procedure TW0082B1F0_1.dep_0082AA94(var P0);
begin end;
procedure dep_004A21B4(var P0; var P1);
begin end;
function dep_0082A7B4(var P0; var P1; var P2; var P3): Boolean;
begin Result := False; end;
procedure TV0082B1F0.sub_0082B1F0;
var S0: array[0..15] of Byte; S10: array[0..11] of Byte; S1C: array[0..11] of Byte; S28: array[0..11] of Byte;
begin
  F128.dep_004A96C4;
  dep_0082AF0C(S0);
  dep_004A21B4(S10, FD0);
  dep_004A21B4(S1C, FC4);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F128.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, F100);
  dep_004A21B4(S1C, FF4);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F128.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, F10C);
  dep_004A21B4(S1C, F118);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F128.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, FDC);
  dep_004A21B4(S1C, FE8);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F128.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, FD0);
  dep_004A21B4(S1C, F100);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F128.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, F100);
  dep_004A21B4(S1C, F10C);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F128.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, F10C);
  dep_004A21B4(S1C, FDC);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F128.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, FDC);
  dep_004A21B4(S1C, FD0);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F128.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, FC4);
  dep_004A21B4(S1C, FF4);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F128.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, FF4);
  dep_004A21B4(S1C, F118);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F128.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, F118);
  dep_004A21B4(S1C, FE8);
  if dep_0082A7B4(S10, S1C, S0, S28) then begin
F128.dep_0082AA94(S28);
end;
  dep_004A21B4(S10, FE8);
  dep_004A21B4(S1C, FC4);
  if not dep_0082A7B4(S10, S1C, S0, S28) then Exit;
  F128.dep_0082AA94(S28);
end;
end.
