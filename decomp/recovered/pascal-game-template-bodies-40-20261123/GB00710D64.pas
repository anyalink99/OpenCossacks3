unit GB00710D64;
interface
type
TV00710D64 = class;
TW00710D64_1 = class;
TW00710D64_2 = class;
TW00710D64_3 = class;
TW00710D64_4 = class;
TW00710D64_5 = class;
TP00710D64 = class(TObject) destructor Destroy; override; end;
TV00710D64 = class(TP00710D64)
  Pad0: array[0..71] of Byte;
  F4C: Integer;
  F50: Integer;
  F54: TW00710D64_1;
  F58: Integer;
  F5C: Integer;
  F60: Integer;
  F64: Integer;
  F68: Integer;
  F6C: TW00710D64_2;
  F70: Integer;
  F74: Byte;
  Pad1: array[0..18] of Byte;
  F88: Integer;
  Pad2: array[0..219] of Byte;
  F168: Integer;
  Pad3: array[0..35] of Byte;
  F190: Integer;
  F194: Integer;
  Pad4: array[0..15] of Byte;
  F1A8: Integer;
  F1AC: Integer;
  F1B0: Integer;
  F1B4: Integer;
  procedure dep_007179A4(P0: Integer);
  procedure dep_00717B14;
  destructor Destroy; override;
end;
TW00710D64_1 = class(TObject)
  procedure dep_0057C668(P0: Integer);
end;
TW00710D64_2 = class(TObject)
  procedure dep_005B58A4(P0: Integer);
end;
TW00710D64_3 = class(TObject)

end;
TW00710D64_4 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW00710D64_5;
end;
TW00710D64_5 = class(TObject)

end;
var dep_008FA508: TW00710D64_3;
procedure dep_0089151C(var P0);
function dep_0070599C: Boolean;
function dep_00705944: TW00710D64_4;
procedure dep_00705D34(P0: TObject; P1: Integer);
implementation
procedure TV00710D64.dep_007179A4(P0: Integer);
begin end;
procedure TV00710D64.dep_00717B14;
begin end;
procedure TW00710D64_1.dep_0057C668(P0: Integer);
begin end;
procedure TW00710D64_2.dep_005B58A4(P0: Integer);
begin end;
procedure dep_0089151C(var P0);
begin end;
function dep_0070599C: Boolean;
begin Result := False; end;
function dep_00705944: TW00710D64_4;
begin Result := nil; end;
procedure dep_00705D34(P0: TObject; P1: Integer);
begin end;
destructor TP00710D64.Destroy;
begin end;
destructor TV00710D64.Destroy;
begin
  dep_007179A4(0);
  dep_00717B14;
  F74 := 0;
  F54.dep_0057C668(0);
  F6C.dep_005B58A4(0);
  dep_0089151C(F64);
  dep_0089151C(F68);
  dep_0089151C(F60);
  dep_0089151C(F5C);
  dep_0089151C(F50);
  dep_0089151C(F58);
  dep_0089151C(F54);
  dep_0089151C(F70);
  dep_0089151C(F168);
  dep_0089151C(F88);
  dep_0089151C(F6C);
  dep_0089151C(F190);
  dep_0089151C(F1A8);
  dep_0089151C(F1AC);
  dep_0089151C(F1B0);
  dep_0089151C(F1B4);
  dep_0089151C(F4C);
  dep_0089151C(F194);
  if Pointer(Self) = Pointer(dep_008FA508) then begin
dep_008FA508 := TW00710D64_3(0);
end;
  if (dep_0070599C) and (TObject(dep_00705944.F4C) = Self) then begin
dep_00705D34(dep_00705944, 0);
end;
  inherited Destroy;
end;
end.
