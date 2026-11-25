unit GB006D6098;
interface
type
TQ = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Single;
  Pad1: array[0..$74-$48-1] of Byte;
  F74: Single;
end;
TE = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Single;
  Pad1: array[0..$24-$14-1] of Byte;
  F24: Boolean;
  Pad2: array[0..2] of Byte;
  F28: Single;
  F2C, F2D, F2E: Boolean;
  Pad3: array[0..$5D-$2F-1] of Byte;
  F5D: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(X: Integer); virtual;
  procedure dep_006CD350(B: Boolean);
  procedure dep_006CD370(B: Boolean);
  procedure dep_006CD390(B: Boolean);
  procedure dep_006CD3B0(B: Boolean);
  procedure dep_006CD3F0(B: Boolean);
  procedure dep_006CD410(B: Boolean);
  procedure dep_006CD430(B: Boolean);
  procedure dep_006CD450(B: Boolean);
  procedure dep_006CD490(B: Boolean);
  procedure dep_006CD4B0(B: Boolean);
  procedure dep_006CD508(B: Boolean);
  procedure dep_006CD528(B: Boolean);
  procedure dep_006CD548(B: Boolean);
  procedure dep_006CD3D0(B: Boolean);
  procedure dep_006CD470(B: Boolean);
  procedure dep_006CD4D0(B: Boolean);
  procedure dep_006CD4EC(B: Boolean);
  procedure dep_004CC92C(B: Boolean);
  function dep_006D2B14: TQ;
  function dep_006CDA30: Single;
  function dep_006CD9F4: Single;
  procedure dep_006D2B50;
end;
TH = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  function V6(C: TClass): Boolean; virtual;
  function dep_004C4A74(C: TClass): TE;
end;
TG = class(TObject)
  function dep_004CC430: TH;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TG;
end;
TC007C3160 = class(TG)
end;
TV = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  Pad1: array[0..$24-$14-1] of Byte;
  F24, F28: Single;
  Pad2: array[0..$40-$2C-1] of Byte;
  F40: Boolean;
  function dep_006D6040(O: TG): TE;
  function sub_006D6098(O: TG; T: Single): TE;
end;
function dep_004A2B6C(A, B, C: Single): Single;
var dep_006C8930: TClass;
implementation
function dep_004A2B6C(A, B, C: Single): Single; begin Result := 0; end;
procedure TE.V0; begin end;
procedure TE.V1; begin end;
procedure TE.V2; begin end;
procedure TE.V3(X: Integer); begin end;
procedure TE.dep_006CD350(B: Boolean); begin end;
procedure TE.dep_006CD370(B: Boolean); begin end;
procedure TE.dep_006CD390(B: Boolean); begin end;
procedure TE.dep_006CD3B0(B: Boolean); begin end;
procedure TE.dep_006CD3F0(B: Boolean); begin end;
procedure TE.dep_006CD410(B: Boolean); begin end;
procedure TE.dep_006CD430(B: Boolean); begin end;
procedure TE.dep_006CD450(B: Boolean); begin end;
procedure TE.dep_006CD490(B: Boolean); begin end;
procedure TE.dep_006CD4B0(B: Boolean); begin end;
procedure TE.dep_006CD508(B: Boolean); begin end;
procedure TE.dep_006CD528(B: Boolean); begin end;
procedure TE.dep_006CD548(B: Boolean); begin end;
procedure TE.dep_006CD3D0(B: Boolean); begin end;
procedure TE.dep_006CD470(B: Boolean); begin end;
procedure TE.dep_006CD4D0(B: Boolean); begin end;
procedure TE.dep_006CD4EC(B: Boolean); begin end;
procedure TE.dep_004CC92C(B: Boolean); begin end;
function TE.dep_006D2B14: TQ; begin Result := nil; end;
function TE.dep_006CDA30: Single; begin Result := 0; end;
function TE.dep_006CD9F4: Single; begin Result := 0; end;
procedure TE.dep_006D2B50; begin end;
procedure TH.V0; begin end;
procedure TH.V1; begin end;
procedure TH.V2; begin end;
procedure TH.V3; begin end;
procedure TH.V4; begin end;
procedure TH.V5; begin end;
function TH.V6(C: TClass): Boolean; begin Result := False; end;
function TH.dep_004C4A74(C: TClass): TE; begin Result := nil; end;
function TG.dep_004CC430: TH; begin Result := nil; end;
function TG.dep_004C9D90: Integer; begin Result := 0; end;
function TG.dep_004C9D70(I: Integer): TG; begin Result := nil; end;
function TV.dep_006D6040(O: TG): TE; begin Result := nil; end;
function TV.sub_006D6098(O: TG; T: Single): TE;
var I: Integer; F: Single;
begin
  Result := dep_006D6040(O);
  if Result = nil then begin
    if O.dep_004CC430.V6(dep_006C8930) then begin
      Result := O.dep_004CC430.dep_004C4A74(dep_006C8930);
      Result.V3(F10);
      Result.dep_006CD350(False);
      Result.dep_006CD370(False);
      Result.dep_006CD390(False);
      Result.dep_006CD3B0(False);
      Result.dep_006CD3F0(False);
      Result.dep_006CD410(False);
      Result.dep_006CD430(False);
      Result.dep_006CD450(False);
      Result.dep_006CD490(False);
      Result.dep_006CD4B0(False);
      Result.dep_006CD508(False);
      Result.dep_006CD528(False);
      Result.dep_006CD548(False);
      Result.dep_006CD3D0(True);
      Result.dep_006CD470(True);
      Result.dep_006CD4D0(True);
      Result.dep_006CD4EC(True);
      Result.F24 := True;
      Result.dep_004CC92C(True);
      Result.F2D := False;
      Result.F2E := False;
      Result.F5D := False;
      Result.F2C := True;
      Result.F10 := 0;
      with Result.dep_006D2B14 do begin F44 := Self.F28; F74 := Self.F24; end;
      with Result.dep_006D2B14 do begin F44 := T; F74 := 0; end;
      Result.F28 := 0;
    end;
  end else if (Result.dep_006CDA30 <> T) or Result.F5D then begin
    F := dep_004A2B6C(Result.dep_006CD9F4, Result.dep_006CDA30, Result.F10);
    Result.dep_006D2B50;
    with Result.dep_006D2B14 do begin F44 := F; F74 := Self.F24; end;
    with Result.dep_006D2B14 do begin F44 := T; F74 := 0; end;
    Result.F28 := 0;
    Result.F10 := 0;
    Result.F5D := False;
  end;
  if F40 and (O <> nil) and (Result <> nil) then
    if O is TC007C3160 then
      for I := 1 to O.dep_004C9D90 - 1 do sub_006D6098(O.dep_004C9D70(I), T)
    else
      for I := 0 to O.dep_004C9D90 - 1 do sub_006D6098(O.dep_004C9D70(I), T);
end;
end.
