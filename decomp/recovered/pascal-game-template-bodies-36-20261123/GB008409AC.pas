unit GB008409AC;
interface
type
TW008409AC_0 = class;
TV008409AC = class;
TW008409AC_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
  procedure dep_00846A88(const P0: AnsiString);
end;
TV008409AC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: Integer;
  F18: Integer;
  procedure dep_00839488(P0: TObject);
  procedure sub_008409AC(A: TW008409AC_0);
end;
implementation
procedure TW008409AC_0.V0;
begin end;
procedure TW008409AC_0.V1;
begin end;
procedure TW008409AC_0.V2;
begin end;
procedure TW008409AC_0.V3;
begin end;
procedure TW008409AC_0.V4(var P0; P1: Integer);
begin end;
procedure TW008409AC_0.dep_00846A88(const P0: AnsiString);
begin end;
procedure TV008409AC.dep_00839488(P0: TObject);
begin end;
procedure TV008409AC.sub_008409AC(A: TW008409AC_0);
begin
  if A = nil then Exit;
  dep_00839488(A);
  A.dep_00846A88(FC);
  A.dep_00846A88(F10);
  A.V4(F14, 4);
  A.V4(F18, 4);
end;
end.
