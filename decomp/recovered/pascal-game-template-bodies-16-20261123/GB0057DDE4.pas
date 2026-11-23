unit GB0057DDE4;
interface
type
TV0057DDE4 = class;
TW0057DDE4_1 = class;
TV0057DDE4 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  Pad1: array[0..3] of Byte;
  F24: Integer;
  procedure sub_0057DDE4(A: TW0057DDE4_1);
end;
TW0057DDE4_1 = class(TObject)
  procedure dep_00895F6C(var P0; const P1: AnsiString);
  procedure dep_00895E58(var P0; const P1: AnsiString);
  procedure dep_008972DC(const P0: AnsiString; var P1; P2: Integer);
end;
implementation
procedure TW0057DDE4_1.dep_00895F6C(var P0; const P1: AnsiString);
begin end;
procedure TW0057DDE4_1.dep_00895E58(var P0; const P1: AnsiString);
begin end;
procedure TW0057DDE4_1.dep_008972DC(const P0: AnsiString; var P1; P2: Integer);
begin end;
procedure TV0057DDE4.sub_0057DDE4(A: TW0057DDE4_1);
begin
  if Pointer(A) = nil then Exit;
  A.dep_00895F6C(F8, 'TextureName');
  A.dep_00895E58(FC, 'XOffset');
  A.dep_00895E58(F10, 'YOffset');
  A.dep_00895E58(F18, 'TextXOffset');
  A.dep_00895E58(F14, 'TextYOffset');
  A.dep_00895E58(F1C, 'CursorIndex');
  A.dep_008972DC('TextColor', F24, 4);
end;
end.
