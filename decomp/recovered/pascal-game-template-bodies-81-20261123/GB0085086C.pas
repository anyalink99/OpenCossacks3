unit GB0085086C;
interface
type
TN = class(TObject)
  procedure dep_0084FE78(O: TObject);
end;
TD0084FC68 = class(TN) constructor dep_0084FC68(A: Integer); end;
TD0084FC68C = class of TD0084FC68;
TF = class(TObject)
  procedure dep_008708D4(O: TF);
end;
TS = class(TObject) public
  F4, F8, FC, F10: Integer; F14: AnsiString; F18: Integer; F1C: TF; F20: Integer; F24: TN;
  procedure dep_008511E0;
  procedure dep_0085093C(N: TN);
  function dep_00424D50(I: Integer): TObject;
  procedure sub_0085086C(Src: TS);
end;
var dep_0084E590: TD0084FC68C;
implementation
procedure TN.dep_0084FE78(O: TObject); begin end;
constructor TD0084FC68.dep_0084FC68(A: Integer); begin end;
procedure TF.dep_008708D4(O: TF); begin end;
procedure TS.dep_008511E0; begin end;
procedure TS.dep_0085093C(N: TN); begin end;
function TS.dep_00424D50(I: Integer): TObject; begin Result := nil; end;
procedure TS.sub_0085086C(Src: TS);
var I: Integer; N: TN;
begin
  if Src = nil then Exit;
  dep_008511E0;
  F10 := Src.F10;
  F14 := Src.F14;
  F18 := Src.F18;
  F1C.dep_008708D4(Src.F1C);
  F24.dep_0084FE78(Src.F24);
  for I := 0 to Src.F8 - 1 do begin
    N := dep_0084E590.dep_0084FC68(F18);
    dep_0085093C(N);
    N.dep_0084FE78(dep_00424D50(I));
  end;
end;
end.
