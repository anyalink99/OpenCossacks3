unit GB0054685C;
interface
type
TW0054685C_0 = class;
TV0054685C = class;
TW0054685C_0 = class(TObject)
  procedure dep_008970B0(const P0: AnsiString; P1: Integer);
  procedure dep_00896E90(const P0: AnsiString; P1: Byte);
  procedure dep_0089713C(const P0: AnsiString; P1: Single);
end;
TV0054685C = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Byte;
  F11: Byte;
  Pad0: array[0..1] of Byte;
  F14: Single;
  Pad1: array[0..3] of Byte;
  F1C: Single;
  Pad2: array[0..3] of Byte;
  F24: Single;
  Pad3: array[0..3] of Byte;
  F2C: Single;
  procedure sub_0054685C(A: TW0054685C_0);
end;
implementation
procedure TW0054685C_0.dep_008970B0(const P0: AnsiString; P1: Integer);
begin end;
procedure TW0054685C_0.dep_00896E90(const P0: AnsiString; P1: Byte);
begin end;
procedure TW0054685C_0.dep_0089713C(const P0: AnsiString; P1: Single);
begin end;
procedure TV0054685C.sub_0054685C(A: TW0054685C_0);
begin
  if A = nil then Exit;
  A.dep_008970B0('ShaderID', F4);
  A.dep_008970B0('ShaderIDNoBones', F8);
  A.dep_008970B0('ShaderIDIM', FC);
  A.dep_00896E90('MatDisableInIMMode', F10);
  A.dep_00896E90('NoRenderInIMMode', F11);
  A.dep_0089713C('MinDist', F14);
  A.dep_0089713C('MaxDist', F1C);
  A.dep_0089713C('MinDistIM', F24);
  A.dep_0089713C('MaxDistIM', F2C);
end;
end.
