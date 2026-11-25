unit GB0058B88C;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TW0058B88C_0 = class;
TW0058B88C_1 = class;
TV0058B88C = class;
TW0058B88C_0 = class(TObject)

end;
TW0058B88C_1 = class(TObject)

end;
TV0058B88C = class(TObject)
  procedure dep_0058B680(P0: Boolean);
  procedure dep_0058B684(P0: Boolean);
  procedure dep_0058B688(P0: Boolean);
  procedure dep_0058B68C(P0: Single);
  procedure dep_0058B69C(P0: Integer);
  procedure dep_0058B6A0(P0: Integer);
  procedure dep_0058B6A4(P0: Integer);
  procedure sub_0058B88C(A: Byte);
end;
var dep_00894E68: TD008986C0C;
procedure dep_0089917C(P0: TObject; P1: Byte);
function dep_008990A4(P0: TObject; P1: Integer): Integer;
function dep_00895DFC(P0: TObject; var P1; const P2: AnsiString): Boolean;
function dep_00895F10(P0: TObject; var P1; const P2: AnsiString): Boolean;
function dep_00895E58(P0: TObject; var P1; const P2: AnsiString): Boolean;
implementation
constructor TD008986C0.dep_008986C0;
begin end;
procedure TV0058B88C.dep_0058B680(P0: Boolean);
begin end;
procedure TV0058B88C.dep_0058B684(P0: Boolean);
begin end;
procedure TV0058B88C.dep_0058B688(P0: Boolean);
begin end;
procedure TV0058B88C.dep_0058B68C(P0: Single);
begin end;
procedure TV0058B88C.dep_0058B69C(P0: Integer);
begin end;
procedure TV0058B88C.dep_0058B6A0(P0: Integer);
begin end;
procedure TV0058B88C.dep_0058B6A4(P0: Integer);
begin end;
procedure dep_0089917C(P0: TObject; P1: Byte);
begin end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
function dep_00895DFC(P0: TObject; var P1; const P2: AnsiString): Boolean;
begin Result := False; end;
function dep_00895F10(P0: TObject; var P1; const P2: AnsiString): Boolean;
begin Result := False; end;
function dep_00895E58(P0: TObject; var P1; const P2: AnsiString): Boolean;
begin Result := False; end;
procedure TV0058B88C.sub_0058B88C(A: Byte);
var L0: TD008986C0; L1: TW0058B88C_1; S0: Integer; S4: Boolean; S8: Single;
begin
  L0 := dep_00894E68.dep_008986C0;
  dep_0089917C(L0, A);
  L1 := TW0058B88C_1(dep_008990A4(L0, 0));
  if L1 <> nil then begin
if dep_00895DFC(L1, S4, 'visible') then begin
dep_0058B680(S4);
end;
if dep_00895DFC(L1, S4, 'active') then begin
dep_0058B684(S4);
end;
if dep_00895DFC(L1, S4, 'twinkle') then begin
dep_0058B688(S4);
end;
if dep_00895F10(L1, S8, 'radius') then begin
dep_0058B68C(S8);
end;
if dep_00895E58(L1, S0, 'maxstarscount') then begin
dep_0058B69C(S0);
end;
if dep_00895E58(L1, S0, 'starthour') then begin
dep_0058B6A0(S0);
end;
if dep_00895E58(L1, S0, 'endhour') then begin
dep_0058B6A4(S0);
end;
end;
  L0.Free;
end;
end.
