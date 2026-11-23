unit GB005E2134;
interface
type
TW005E2134_0 = class;
TV005E2134 = class;
TW005E2134_2 = class;
TW005E2134_0 = class(TObject)
  procedure dep_00897E44(const P0: AnsiString; P1: Integer; P2: Integer);
  procedure dep_00897F78(const P0: AnsiString; P1: Byte; P2: Integer);
  procedure dep_00897DB8(const P0: AnsiString; P1: Integer; P2: Integer);
  function dep_00895430(const P0: AnsiString): Integer;
end;
TV005E2134 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW005E2134_2;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  F19: Byte;
  Pad1: array[0..1] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Byte;
  F41: Byte;
  F42: Byte;
  F43: Byte;
  F44: Integer;
  procedure sub_005E2134(A: TW005E2134_0);
end;
TW005E2134_2 = class(TObject)
  procedure dep_005E1B70(P0: TObject);
end;
procedure dep_00898270(P0: Integer; P1: Integer; P2: Byte);
implementation
procedure TW005E2134_0.dep_00897E44(const P0: AnsiString; P1: Integer; P2: Integer);
begin end;
procedure TW005E2134_0.dep_00897F78(const P0: AnsiString; P1: Byte; P2: Integer);
begin end;
procedure TW005E2134_0.dep_00897DB8(const P0: AnsiString; P1: Integer; P2: Integer);
begin end;
function TW005E2134_0.dep_00895430(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TW005E2134_2.dep_005E1B70(P0: TObject);
begin end;
procedure dep_00898270(P0: Integer; P1: Integer; P2: Byte);
begin end;
procedure TV005E2134.sub_005E2134(A: TW005E2134_0);
begin
  if A = nil then Exit;
  A.dep_00897E44('ID', FC, 0);
  A.dep_00897E44('Table', F10, 0);
  A.dep_00897E44('Key', F14, 0);
  A.dep_00897F78('Clear', F18, 1);
  A.dep_00897F78('History', F19, 1);
  A.dep_00897E44('Icon', F1C, 0);
  A.dep_00897E44('Style', F20, 0);
  A.dep_00897E44('Caption', F24, 0);
  A.dep_00897E44('BackgroundImage', F28, 0);
  A.dep_00897DB8('Priority', F2C, 0);
  A.dep_00897E44('OnCreate', F30, 0);
  A.dep_00897E44('OnParser', F34, 0);
  A.dep_00897E44('OnClose', F38, 0);
  F8.dep_005E1B70(A);
  A.dep_00897E44('OnProgress', F3C, 0);
  A.dep_00897F78('Enable', F40, 1);
  A.dep_00897F78('Visible', F41, 1);
  A.dep_00897F78('Unique', F42, 0);
  A.dep_00897F78('UniqueEnable', F43, 0);
  dep_00898270(A.dep_00895430('Custom'), F44, 1);
end;
end.
