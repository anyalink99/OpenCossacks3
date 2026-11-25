unit GB0053BECC;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TOb = class(TObject)
  procedure dep_0053C0B0(var R: TVec4);
  procedure dep_0053C0E0(var R: TVec4);
end;
var
  dep_00903010: AnsiString;
  dep_00903014: AnsiString;
  dep_00903018: AnsiString;
  dep_0090301C: AnsiString;
  dep_00903020: AnsiString;
  dep_00903024: AnsiString;
  dep_00903028: AnsiString;
function dep_0040C138(const S: AnsiString): AnsiString;
function dep_0040BD3C(const S: AnsiString): AnsiString;
procedure dep_0089ACB0(const S: AnsiString; X: Integer; var R: TVec4);
function sub_0053BECC(const S: AnsiString; X: Integer; const A, B, C, D: TVec4; O: TOb): TVec4;
implementation
procedure TOb.dep_0053C0B0(var R: TVec4); begin end;
procedure TOb.dep_0053C0E0(var R: TVec4); begin end;
function dep_0040C138(const S: AnsiString): AnsiString; begin end;
function dep_0040BD3C(const S: AnsiString): AnsiString; begin end;
procedure dep_0089ACB0(const S: AnsiString; X: Integer; var R: TVec4); begin end;
function sub_0053BECC(const S: AnsiString; X: Integer; const A, B, C, D: TVec4; O: TOb): TVec4;
begin
  if dep_0040BD3C(dep_0040C138(S)) = dep_0040BD3C(dep_00903010) then
    Result := A
  else if dep_0040BD3C(dep_0040C138(S)) = dep_0040BD3C(dep_00903014) then
    Result := B
  else if dep_0040BD3C(dep_0040C138(S)) = dep_0040BD3C(dep_00903018) then
    Result := C
  else if dep_0040BD3C(dep_0040C138(S)) = dep_0040BD3C(dep_0090301C) then
    Result := D
  else if dep_0040BD3C(dep_0040C138(S)) = dep_0040BD3C(dep_00903024) then
    O.dep_0053C0B0(Result)
  else if dep_0040BD3C(dep_0040C138(S)) = dep_0040BD3C(dep_00903028) then
    O.dep_0053C0E0(Result)
  else
    dep_0089ACB0(S, X, Result);
end;
end.
