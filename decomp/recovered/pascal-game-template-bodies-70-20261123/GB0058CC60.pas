unit GB0058CC60;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TW0 = class(TObject)
  function dep_00895F10(var F: Single; const Name: AnsiString): Boolean;
  function dep_0089667C(var V: TVec4; const Name: AnsiString; N: Integer): Boolean;
  function dep_00895E58(var I: Integer; const Name: AnsiString): Boolean;
end;
TW1 = class(TObject)
  procedure dep_004E9A90(const V: TVec4);
end;
TV0058CC60 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW1;
  F10: TW1;
  Pad1: array[0..7] of Byte;
  F1C: Single;
  F20: Single;
  procedure dep_0058CBB8(F: Single);
  procedure dep_0058CBF8(F: Single);
  procedure dep_0058CC38(I: Integer);
  procedure dep_0058CC4C(I: Integer);
  function sub_0058CC60(A: TW0): Boolean;
end;
implementation
function TW0.dep_00895F10(var F: Single; const Name: AnsiString): Boolean;
begin Result := False; end;
function TW0.dep_0089667C(var V: TVec4; const Name: AnsiString; N: Integer): Boolean;
begin Result := False; end;
function TW0.dep_00895E58(var I: Integer; const Name: AnsiString): Boolean;
begin Result := False; end;
procedure TW1.dep_004E9A90(const V: TVec4);
begin end;
procedure TV0058CC60.dep_0058CBB8(F: Single);
begin end;
procedure TV0058CC60.dep_0058CBF8(F: Single);
begin end;
procedure TV0058CC60.dep_0058CC38(I: Integer);
begin end;
procedure TV0058CC60.dep_0058CC4C(I: Integer);
begin end;
function TV0058CC60.sub_0058CC60(A: TW0): Boolean;
var V: TVec4; I: Integer; F: Single;
begin
  Result := False;
  if A <> nil then begin
    if A.dep_00895F10(F, 'startangle') then dep_0058CBB8(F);
    if A.dep_00895F10(F, 'stopangle') then dep_0058CBF8(F);
    if A.dep_0089667C(V, 'startcolor', 4) then FC.dep_004E9A90(V);
    if A.dep_0089667C(V, 'stopcolor', 4) then F10.dep_004E9A90(V);
    if A.dep_00895E58(I, 'slices') then dep_0058CC38(I);
    if A.dep_00895E58(I, 'stacks') then dep_0058CC4C(I);
    if A.dep_00895F10(F, 'startangleuv') then F1C := F;
    if A.dep_00895F10(F, 'stopangleuv') then F20 := F;
    Result := True;
  end;
end;
end.
