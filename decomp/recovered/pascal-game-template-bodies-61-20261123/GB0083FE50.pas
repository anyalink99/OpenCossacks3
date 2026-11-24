unit GB0083FE50;
interface
type
TW0083FE50_0 = class;
TV0083FE50 = class;
TW0083FE50_2 = class;
TW0083FE50_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
  procedure dep_00846A88(const P0: AnsiString);
end;
TV0083FE50 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: TW0083FE50_2;
  F14: AnsiString;
  F18: AnsiString;
  F1C: AnsiString;
  F20: Byte;
  F21: array[0..2] of Byte;
  F24: Integer;
  F28: AnsiString;
  Pad1: array[0..3] of Byte;
  F30: AnsiString;
  Pad2: array[0..3] of Byte;
  F38: AnsiString;
  Pad3: array[0..3] of Byte;
  F40: AnsiString;
  procedure dep_00839488(P0: TObject);
  procedure sub_0083FE50(A: TW0083FE50_0);
end;
TW0083FE50_2 = class(TObject)
  procedure dep_00863620(P0: TObject);
end;
implementation
procedure TW0083FE50_0.V0;
begin end;
procedure TW0083FE50_0.V1;
begin end;
procedure TW0083FE50_0.V2;
begin end;
procedure TW0083FE50_0.V3;
begin end;
procedure TW0083FE50_0.V4(var P0; P1: Integer);
begin end;
procedure TW0083FE50_0.dep_00846A88(const P0: AnsiString);
begin end;
procedure TV0083FE50.dep_00839488(P0: TObject);
begin end;
procedure TW0083FE50_2.dep_00863620(P0: TObject);
begin end;
procedure TV0083FE50.sub_0083FE50(A: TW0083FE50_0);
begin
  if A = nil then Exit;
  dep_00839488(A);
  A.V4(FC, 1);
  F10.dep_00863620(A);
  A.dep_00846A88(F14);
  A.dep_00846A88(F18);
  A.dep_00846A88(F1C);
  A.dep_00846A88(F28);
  A.dep_00846A88(F30);
  A.dep_00846A88(F38);
  A.dep_00846A88(F40);
  A.V4(F20, 1);
  A.V4(F21, 1);
  A.V4(F24, 4);
end;
end.
