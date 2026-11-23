unit GB0059DF54;
interface
type
TV0059DF54 = class;
TW0059DF54_1 = class;
TV0059DF54 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: Integer;
  Pad1: array[0..63] of Byte;
  FA0: Byte;
  FA1: Byte;
  Pad2: array[0..1] of Byte;
  FA4: Integer;
  FA8: Integer;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  Pad3: array[0..11] of Byte;
  FC4: TW0059DF54_1;
  Pad4: array[0..7] of Byte;
  FD0: Word;
  FD2: Word;
  FD4: Integer;
  Pad5: array[0..7] of Byte;
  FE0: Word;
  FE2: Word;
  FE4: Integer;
  Pad6: array[0..7] of Byte;
  FF0: AnsiString;
  Pad7: array[0..7] of Byte;
  FFC: Integer;
  procedure dep_004CC3C0(P0: Byte);
  procedure sub_0059DF54;
end;
TW0059DF54_1 = class(TObject)
  procedure dep_00592BB4;
end;
procedure dep_0058829C(P0: Integer);
procedure dep_00872DE4(P0: Integer);
procedure dep_0058DB94(P0: Integer);
procedure dep_0058EA3C(P0: Integer);
procedure dep_00590E00(P0: Integer);
procedure dep_00592BB8(P0: TObject; P1: Integer);
implementation
procedure TV0059DF54.dep_004CC3C0(P0: Byte);
begin end;
procedure TW0059DF54_1.dep_00592BB4;
begin end;
procedure dep_0058829C(P0: Integer);
begin end;
procedure dep_00872DE4(P0: Integer);
begin end;
procedure dep_0058DB94(P0: Integer);
begin end;
procedure dep_0058EA3C(P0: Integer);
begin end;
procedure dep_00590E00(P0: Integer);
begin end;
procedure dep_00592BB8(P0: TObject; P1: Integer);
begin end;
procedure TV0059DF54.sub_0059DF54;
var T0: Integer; T1: Integer; T2: Integer; T3: Integer; T4: Integer; T5: TW0059DF54_1;
begin
  dep_004CC3C0(1);
  FA0 := 1;
  FA1 := 1;
  FD0 := 7;
  FD2 := 20;
  FD4 := 1120403456;
  FE0 := 20;
  FE2 := 7;
  FE4 := 1120403456;
  T0 := FA8;
  if Pointer(T0) <> nil then begin
dep_0058829C(T0);
end;
  T1 := FA4;
  if Pointer(T1) <> nil then begin
dep_00872DE4(T1);
end;
  T2 := FAC;
  if Pointer(T2) <> nil then begin
dep_0058DB94(T2);
end;
  T3 := FB0;
  if Pointer(T3) <> nil then begin
dep_0058EA3C(T3);
end;
  T4 := FB4;
  if Pointer(T4) <> nil then begin
dep_00590E00(T4);
end;
  T5 := FC4;
  if T5 <> nil then begin
dep_00592BB8(T5, F5C);
FC4.dep_00592BB4;
end;
  FF0 := '';
  FFC := 0;
end;
end.
