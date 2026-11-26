unit GB0053DF88;
interface
procedure dep_00407940(const W: WideString; var S: AnsiString);
function dep_0040846C(CodePage, Flags: Cardinal; W: PWideChar; WLen: Integer; S: PChar; SLen: Integer; Def: PChar; UsedDef: Pointer): Integer; stdcall;
procedure sub_0053DF88(const W: WideString; CP: Cardinal; var S: AnsiString);
implementation
procedure dep_00407940(const W: WideString; var S: AnsiString); begin end;
function dep_0040846C(CodePage, Flags: Cardinal; W: PWideChar; WLen: Integer; S: PChar; SLen: Integer; Def: PChar; UsedDef: Pointer): Integer; stdcall; begin Result := 0; end;
procedure sub_0053DF88(const W: WideString; CP: Cardinal; var S: AnsiString);
var L, N: Integer;
begin
  if CP = 65001 then
    dep_00407940(W, S)
  else
  begin
    L := Length(W);
    N := dep_0040846C(CP, 0, PWideChar(W), L, nil, 0, nil, nil);
    SetLength(S, N);
    dep_0040846C(CP, 0, PWideChar(W), L, PChar(S), N, nil, nil);
  end;
end;
end.
