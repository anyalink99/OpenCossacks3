unit GB006D2C20;
interface
type
TR16 = array[0..15] of Byte;
TS = class(TObject)
  procedure dep_0042C238(I: Integer);
  procedure dep_0042BA14(B: Boolean);
  procedure dep_0042DA78(I: Integer);
  procedure dep_0042B928(const Buf; Count: Integer);
  procedure dep_0042C108(V: Single);
end;
TP006D2C20 = class(TObject)
  procedure Save(S: TS); virtual;
end;
TV006D2C20 = class(TP006D2C20)
  Pad0: array[0..11] of Byte;
  F10: Boolean;
  F11: Byte;
  Pad1: array[0..1] of Byte;
  F14: Integer;
  Pad2: array[0..3] of Byte;
  F1C: TR16;
  F2C: TR16;
  F3C: TR16;
  F4C: TR16;
  F5C: Single;
  F60: Integer;
  F64: TR16;
  F74: Byte;
  F75: Byte;
  F76: Boolean;
  F77: Boolean;
  F78: Boolean;
  F79: Boolean;
  F7A: Boolean;
  F7B: Boolean;
  F7C: Boolean;
  F7D: Boolean;
  F7E: Boolean;
  F7F: Boolean;
  F80: Boolean;
  F81: Boolean;
  F82: Boolean;
  F83: Boolean;
  procedure Save(S: TS); override;
end;
implementation
procedure TS.dep_0042C238(I: Integer); begin end;
procedure TS.dep_0042BA14(B: Boolean); begin end;
procedure TS.dep_0042DA78(I: Integer); begin end;
procedure TS.dep_0042B928(const Buf; Count: Integer); begin end;
procedure TS.dep_0042C108(V: Single); begin end;
procedure TP006D2C20.Save(S: TS); begin end;
procedure TV006D2C20.Save(S: TS);
begin
  inherited Save(S);
  S.dep_0042C238(0);
  S.dep_0042BA14(F10);
  S.dep_0042C238(F11);
  S.dep_0042DA78(F14);
  S.dep_0042B928(F1C, 16);
  S.dep_0042B928(F2C, 16);
  S.dep_0042B928(F3C, 16);
  S.dep_0042B928(F4C, 16);
  S.dep_0042C108(F5C);
  S.dep_0042C238(F60);
  S.dep_0042B928(F64, 16);
  S.dep_0042C238(F74);
  S.dep_0042C238(F75);
  S.dep_0042BA14(F76);
  S.dep_0042BA14(F77);
  S.dep_0042BA14(F78);
  S.dep_0042BA14(F79);
  S.dep_0042BA14(F7A);
  S.dep_0042BA14(F7B);
  S.dep_0042BA14(F7C);
  S.dep_0042BA14(F7D);
  S.dep_0042BA14(F7E);
  S.dep_0042BA14(F7F);
  S.dep_0042BA14(F80);
  S.dep_0042BA14(F81);
  S.dep_0042BA14(F82);
  S.dep_0042BA14(F83);
end;
end.
