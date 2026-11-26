unit GB00867CDC;
interface
type
TD0086D4D4 = class(TObject)
  constructor dep_0086D4D4;
  procedure dep_0086D598(const S: AnsiString);
end;
TD0086D4D4C = class of TD0086D4D4;
TG = class(TObject)
  procedure V00; virtual; procedure V01; virtual; procedure V02; virtual; procedure V03; virtual;
  procedure V04; virtual; procedure V05; virtual;
  function V06(I: Integer): TObject; virtual;
  procedure V07; virtual; procedure V08; virtual; procedure V09; virtual; procedure V10; virtual;
  procedure V11; virtual; procedure V12; virtual; procedure V13; virtual; procedure V14; virtual;
  function V15(const S: AnsiString; O: TObject): Integer; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual;
  function V21(const S: AnsiString): Integer; virtual;
end;
var dep_00905278: TG; dep_00867058: TD0086D4D4C;
function dep_004C3618(const S: AnsiString): Boolean;
function sub_00867CDC(const S: AnsiString): TD0086D4D4;
implementation
constructor TD0086D4D4.dep_0086D4D4; begin end;
procedure TD0086D4D4.dep_0086D598(const S: AnsiString); begin end;
procedure TG.V00; begin end; procedure TG.V01; begin end; procedure TG.V02; begin end; procedure TG.V03; begin end;
procedure TG.V04; begin end; procedure TG.V05; begin end;
function TG.V06(I: Integer): TObject; begin Result := nil; end;
procedure TG.V07; begin end; procedure TG.V08; begin end; procedure TG.V09; begin end; procedure TG.V10; begin end;
procedure TG.V11; begin end; procedure TG.V12; begin end; procedure TG.V13; begin end; procedure TG.V14; begin end;
function TG.V15(const S: AnsiString; O: TObject): Integer; begin Result := 0; end;
procedure TG.V16; begin end; procedure TG.V17; begin end; procedure TG.V18; begin end; procedure TG.V19; begin end;
procedure TG.V20; begin end;
function TG.V21(const S: AnsiString): Integer; begin Result := 0; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
function sub_00867CDC(const S: AnsiString): TD0086D4D4;
var I: Integer;
begin
  I := dep_00905278.V21(S);
  if I >= 0 then
    Result := TD0086D4D4(dep_00905278.V06(I))
  else if S = '' then
    Result := nil
  else if dep_004C3618(S) then begin
    Result := dep_00867058.dep_0086D4D4;
    dep_00905278.V15(S, Result);
    Result.dep_0086D598(S);
  end else
    Result := nil;
end;
end.
