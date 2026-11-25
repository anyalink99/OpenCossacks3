unit GB00879E84;
interface
type
TW = class(TObject)
  procedure dep_0042C238(V: Integer);
  procedure dep_0042DA78(const S: AnsiString);
  procedure dep_0042BA14(B: Boolean);
  procedure dep_0042C108(V: Single);
  procedure dep_0042B928(const Buf; Count: Integer);
end;
T10 = class(TObject)
  Pad0: array[4..$3B] of Byte;
  F3C: AnsiString;
end;
TV12 = record X, Y, Z: Single; end;
TV16 = record X, Y, Z, W: Single; end;
{$A1}
TV = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: T10;
  Pad1: array[$14..$17] of Byte;
  F18: Boolean;
  Pad2: array[$19..$1F] of Byte;
  F20, F24, F28, F2C, F30, F34, F38: Integer;
  F3C, F40: Single;
  F44, F50, F5C: TV12;
  F68, F78: TV16;
  F88, F8C: Single;
  F90, F94: Integer;
  F98, F9C, FA0, FA4: Single;
  FA8, FB0: Double;
  FB8, FBC: Single;
  FC0, FC1: Boolean;
  Pad3: array[$C2..$C3] of Byte;
  FC4, FD4: TV16;
  FE4, FE5: Boolean;
  FE6, FE7: Byte;
  FE8: AnsiString;
  Pad4: array[$EC..$EF] of Byte;
  FF0, FF4, FF8, FFC, F100: Single;
  procedure sub_00879E84(W: TW);
  procedure dep_004CC950(W: TW);
end;
{$A8}
implementation
procedure TW.dep_0042C238(V: Integer); begin end;
procedure TW.dep_0042DA78(const S: AnsiString); begin end;
procedure TW.dep_0042BA14(B: Boolean); begin end;
procedure TW.dep_0042C108(V: Single); begin end;
procedure TW.dep_0042B928(const Buf; Count: Integer); begin end;
procedure TV.dep_004CC950(W: TW); begin end;
procedure TV.sub_00879E84(W: TW);
begin
  dep_004CC950(W);
  W.dep_0042C238(0);
  if F10 <> nil then W.dep_0042DA78(F10.F3C) else W.dep_0042DA78('');
  W.dep_0042BA14(F18);
  W.dep_0042C238(F20);
  W.dep_0042C238(F24);
  W.dep_0042C238(F28);
  W.dep_0042C238(F2C);
  W.dep_0042C238(F30);
  W.dep_0042C238(F38);
  W.dep_0042C238(F34);
  W.dep_0042C108(F3C);
  W.dep_0042C108(F40);
  W.dep_0042B928(F44, 12);
  W.dep_0042B928(F50, 12);
  W.dep_0042B928(F5C, 12);
  W.dep_0042B928(F68, 16);
  W.dep_0042B928(F78, 16);
  W.dep_0042C108(F88);
  W.dep_0042C108(F8C);
  W.dep_0042C238(F90);
  W.dep_0042C238(F94);
  W.dep_0042C108(F9C);
  W.dep_0042C108(F98);
  W.dep_0042C108(FA0);
  W.dep_0042C108(FA4);
  W.dep_0042C108(FA8);
  W.dep_0042C108(FB0);
  W.dep_0042C108(FB8);
  W.dep_0042C108(FBC);
  W.dep_0042BA14(FC0);
  W.dep_0042BA14(FC1);
  W.dep_0042B928(FC4, 16);
  W.dep_0042B928(FD4, 16);
  W.dep_0042BA14(FE4);
  W.dep_0042BA14(FE5);
  W.dep_0042C238(FE6);
  W.dep_0042C238(FE7);
  W.dep_0042DA78(FE8);
  W.dep_0042C108(FF0);
  W.dep_0042C108(FF4);
  W.dep_0042C108(FF8);
  W.dep_0042C108(FFC);
  W.dep_0042C108(F100);
end;
end.
