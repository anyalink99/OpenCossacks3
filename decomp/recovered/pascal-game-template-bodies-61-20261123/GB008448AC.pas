unit GB008448AC;
interface
type
TW008448AC_0 = class;
TV008448AC = class;
TW008448AC_2 = class;
TW008448AC_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
  procedure dep_00846A88(const P0: AnsiString);
end;
TV008448AC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  F19: array[0..2] of Byte;
  F1C: Integer;
  F20: TW008448AC_2;
  F24: AnsiString;
  F28: AnsiString;
  procedure dep_00839488(P0: TObject);
  procedure sub_008448AC(A: TW008448AC_0);
end;
TW008448AC_2 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
end;
implementation
procedure TW008448AC_0.V0;
begin end;
procedure TW008448AC_0.V1;
begin end;
procedure TW008448AC_0.V2;
begin end;
procedure TW008448AC_0.V3;
begin end;
procedure TW008448AC_0.V4(var P0; P1: Integer);
begin end;
procedure TW008448AC_0.dep_00846A88(const P0: AnsiString);
begin end;
procedure TV008448AC.dep_00839488(P0: TObject);
begin end;
procedure TV008448AC.sub_008448AC(A: TW008448AC_0);
var S0: Integer;
begin
  if A = nil then Exit;
  dep_00839488(A);
  A.V4(FC, 1);
  A.V4(F10, 4);
  A.V4(F14, 4);
  A.V4(F18, 1);
  A.V4(F19, 1);
  A.V4(F1C, 4);
  S0 := F20.F24;
  A.V4(S0, 4);
  S0 := F20.F20;
  A.V4(S0, 4);
  S0 := F20.F1C;
  A.V4(S0, 4);
  S0 := F20.F18;
  A.V4(S0, 4);
  A.dep_00846A88(F24);
  A.dep_00846A88(F28);
end;
end.
