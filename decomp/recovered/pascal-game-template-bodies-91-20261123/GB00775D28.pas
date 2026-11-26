unit GB00775D28;
interface
type
TC004E74FC = class(TObject) end;
TC004E73F0 = class(TObject) end;
T24 = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure V24(const S: AnsiString); virtual; abstract;
end;
TG = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: T24;
  function dep_004EC040: AnsiString;
  procedure dep_004EBF9C(const S: AnsiString);
  procedure dep_004EC124(B: Boolean);
end;
TM = class(TObject)
  function dep_004EF158: TG;
end;
TX = class(TObject)
  Pad0: array[0..$230-5] of Byte;
  F230: TM;
  procedure sub_00775D28(const S: AnsiString);
end;
function dep_004C3618(const S: AnsiString): Boolean;
function dep_0088D984(const S: AnsiString): Boolean;
implementation
function TG.dep_004EC040: AnsiString; begin Result := ''; end;
procedure TG.dep_004EBF9C(const S: AnsiString); begin end;
procedure TG.dep_004EC124(B: Boolean); begin end;
function TM.dep_004EF158: TG; begin Result := nil; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
function dep_0088D984(const S: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_00775D28(const S: AnsiString);
begin
  if dep_004C3618(S) then
  begin
    if dep_0088D984(S) then
    begin
      if F230.dep_004EF158.dep_004EC040 <> TC004E74FC.ClassName then
        F230.dep_004EF158.dep_004EBF9C(TC004E74FC.ClassName);
    end
    else
    begin
      if F230.dep_004EF158.dep_004EC040 <> TC004E73F0.ClassName then
        F230.dep_004EF158.dep_004EBF9C(TC004E73F0.ClassName);
    end;
    F230.dep_004EF158.F24.V24(S);
    F230.dep_004EF158.dep_004EC124(False);
  end
  else
    F230.dep_004EF158.dep_004EC124(True);
end;
end.
