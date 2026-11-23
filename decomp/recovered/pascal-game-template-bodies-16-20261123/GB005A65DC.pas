unit GB005A65DC;
interface
type
TV005A65DC = class;
TW005A65DC_1 = class;
TW005A65DC_2 = class;
TW005A65DC_3 = class;
TV005A65DC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: TW005A65DC_3;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  procedure sub_005A65DC(A: TW005A65DC_1);
end;
TW005A65DC_1 = class(TObject)
  procedure dep_00895F6C(var P0; const P1: AnsiString);
  procedure dep_00895E58(var P0; const P1: AnsiString);
  function dep_00896A8C(const P0: AnsiString; P1: Integer): Integer;
  function dep_008959F8(const P0: AnsiString): Integer;
end;
TW005A65DC_2 = class(TObject)
  procedure dep_004EEE8C(P0: Integer);
end;
TW005A65DC_3 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW005A65DC_2;
end;
implementation
procedure TW005A65DC_1.dep_00895F6C(var P0; const P1: AnsiString);
begin end;
procedure TW005A65DC_1.dep_00895E58(var P0; const P1: AnsiString);
begin end;
function TW005A65DC_1.dep_00896A8C(const P0: AnsiString; P1: Integer): Integer;
begin Result := 0; end;
function TW005A65DC_1.dep_008959F8(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TW005A65DC_2.dep_004EEE8C(P0: Integer);
begin end;
procedure TV005A65DC.sub_005A65DC(A: TW005A65DC_1);
begin
  if Pointer(A) = nil then Exit;
  A.dep_00895F6C(F10, 'Name');
  A.dep_00895E58(FC, 'Index');
  A.dep_00895E58(F20, 'CurWidth');
  A.dep_00895E58(F24, 'CurHeight');
  A.dep_00895F6C(F14, 'FileIcon');
  A.dep_00895F6C(F18, 'FileTexture');
  F28 := A.dep_00896A8C('SpotX', 0);
  F2C := A.dep_00896A8C('SpotY', 0);
  F1C.F18.dep_004EEE8C(A.dep_008959F8('TextureMaterial'));
end;
end.
