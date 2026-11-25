//extra GC00704C98
unit GB00704C98;
{$G+}
interface
uses GC00704C98;
type
TW3 = class(TObject)
  F4: Integer;
  Pad0: array[0..$14-9] of Byte;
  F14: Boolean;
  function dep_00892978: Integer;
  procedure dep_00892914(const S: AnsiString);
  procedure dep_00892E98;
  procedure dep_008930C4(const S: AnsiString; D: Int64);
end;
TW2H = class(TW2)
  function dep_008935A8(D: Int64): TW3;
  function dep_008935F4(const S: AnsiString; A: Integer; B: Integer): TW3;
  function dep_008936E0(const S: AnsiString): TW3;
end;
TV00704C98 = class(TObject)
  function sub_00704C98(S: AnsiString; D: Int64): Boolean;
end;
function dep_0040C138(const S: AnsiString): AnsiString;
function dep_0089262C(const S: AnsiString): AnsiString;
implementation
function TW3.dep_00892978: Integer; begin Result := 0; end;
procedure TW3.dep_00892914(const S: AnsiString); begin end;
procedure TW3.dep_00892E98; begin end;
procedure TW3.dep_008930C4(const S: AnsiString; D: Int64); begin end;
function TW2H.dep_008935A8(D: Int64): TW3; begin Result := nil; end;
function TW2H.dep_008935F4(const S: AnsiString; A: Integer; B: Integer): TW3; begin Result := nil; end;
function TW2H.dep_008936E0(const S: AnsiString): TW3; begin Result := nil; end;
function dep_0040C138(const S: AnsiString): AnsiString; begin Result := ''; end;
function dep_0089262C(const S: AnsiString): AnsiString; begin Result := ''; end;
function TV00704C98.sub_00704C98(S: AnsiString; D: Int64): Boolean;
var X: AnsiString; P: TW3;
begin
  X := dep_0089262C(dep_0040C138(S));
  P := TW2H(dep_008F4D44.F34).dep_008935A8(D);
  if P = nil then
    P := TW2H(dep_008F4D44.F34).dep_008935F4(X, 0, 0);
  if P = nil then
    P := TW2H(dep_008F4D44.F34).dep_008936E0(X);
  if P <> nil then begin
    if P.F4 = 0 then begin
      if not P.F14 then
        Dec(dep_008F4D44.F34.F14, P.dep_00892978);
      P.dep_00892914(X);
      P.dep_00892E98;
      if not P.F14 then
        Inc(dep_008F4D44.F34.F14, P.dep_00892978);
    end;
    P.dep_008930C4(X, D);
    Result := True;
  end else
    Result := False;
end;
end.
