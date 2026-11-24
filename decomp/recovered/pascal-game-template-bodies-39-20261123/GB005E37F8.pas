unit GB005E37F8;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TW005E37F8_0 = class;
TW005E37F8_1 = class;
TW005E37F8_2 = class;
TW005E37F8_3 = class;
TW005E37F8_5 = class;
TW005E37F8_6 = class;
TW005E37F8_0 = class(TObject)
  function dep_004C3618: Boolean;
end;
TW005E37F8_1 = class(TObject)

end;
TW005E37F8_2 = class(TObject)

end;
TW005E37F8_3 = class(TObject)

end;
TW005E37F8_5 = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: TW005E37F8_6;
  F58: AnsiString;
  F5C: AnsiString;
  F60: AnsiString;
  procedure dep_005E2AE0(const P0: AnsiString; P1: Integer; P2: Integer);
end;
TW005E37F8_6 = class(TObject)
  procedure dep_005E283C(P0: TObject; P1: Byte);
end;
var dep_00894E68: TD008986C0C;
procedure dep_008990CC(P0: TObject; P1: TObject);
function dep_008990A4(P0: TObject; P1: Integer): Integer;
function dep_008959F8(P0: TObject; const P1: AnsiString): TW005E37F8_3;
function dep_00896BAC(P0: TObject; const P1: AnsiString; const P2: AnsiString): AnsiString;
procedure sub_005E37F8(A: TW005E37F8_5; B: TW005E37F8_0);
implementation
constructor TD008986C0.dep_008986C0;
begin end;
function TW005E37F8_0.dep_004C3618: Boolean;
begin Result := False; end;
procedure TW005E37F8_5.dep_005E2AE0(const P0: AnsiString; P1: Integer; P2: Integer);
begin end;
procedure TW005E37F8_6.dep_005E283C(P0: TObject; P1: Byte);
begin end;
procedure dep_008990CC(P0: TObject; P1: TObject);
begin end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
function dep_008959F8(P0: TObject; const P1: AnsiString): TW005E37F8_3;
begin Result := nil; end;
function dep_00896BAC(P0: TObject; const P1: AnsiString; const P2: AnsiString): AnsiString;
begin Result := ''; end;
procedure sub_005E37F8(A: TW005E37F8_5; B: TW005E37F8_0);
var L0: TD008986C0; L1: TW005E37F8_2; L4: TW005E37F8_3;
begin
  if not B.dep_004C3618 then Exit;
  L0 := dep_00894E68.dep_008986C0;
  dep_008990CC(L0, B);
  L1 := TW005E37F8_2(dep_008990A4(L0, 0));
  if L1 <> nil then begin
L4 := dep_008959F8(L1, 'statemachine');
if L4 <> nil then begin
A.F58 := dep_00896BAC(L4, 'CustomOnInitial', A.F58);
A.F5C := dep_00896BAC(L4, 'CustomOnAfterLoad', A.F5C);
A.F60 := dep_00896BAC(L4, 'CustomOnBeforeSave', A.F60);
end;
A.F54.dep_005E283C(L1, 1);
end;
  L0.Destroy;
  if A.F5C = '' then Exit;
  A.dep_005E2AE0(A.F5C, 0, 0);
end;
end.
