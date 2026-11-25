unit GB00616878;
interface
type
TN = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  function dep_008959F8(const Name: AnsiString): TN;
end;
TK = class(TObject)
  procedure dep_00617CDC(N: TN);
  procedure dep_00617E74;
end;
TV = class(TObject)
  F4, F5, F6, F7, F8, F9: Byte;
  Pad0: array[0..1] of Byte;
  FC: AnsiString;
  F10, F14: Integer;
  F18: Single;
  F1C: Boolean;
  F20: AnsiString;
  F24: Integer;
  F28: TK;
  procedure dep_006160D8(const S: AnsiString);
  procedure dep_00616118(I: Integer);
  function sub_00616878(X: TN): Boolean;
end;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Byte;
var
  dep_008FA324: array[0..2] of AnsiString;
  dep_008FA330: array[0..3] of AnsiString;
  dep_008FA340: array[0..5] of AnsiString;
  dep_008FA358: array[0..1] of AnsiString;
  dep_008FA360: array[0..1] of AnsiString;
implementation
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TN.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TN.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TN.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
procedure TK.dep_00617CDC(N: TN); begin end;
procedure TK.dep_00617E74; begin end;
procedure TV.dep_006160D8(const S: AnsiString); begin end;
procedure TV.dep_00616118(I: Integer); begin end;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Byte; begin Result := 0; end;
function TV.sub_00616878(X: TN): Boolean;
var N: TN;
begin
  if X <> nil then begin
    F4 := dep_00895358(dep_008FA324, X.dep_00896BAC('CondEval', dep_008FA324[F4]), F4);
    F5 := dep_00895358(dep_008FA330, X.dep_00896BAC('CondTyp', dep_008FA330[F5]), F5);
    F6 := dep_00895358(dep_008FA340, X.dep_00896BAC('CondComp', dep_008FA340[F6]), F6);
    F7 := dep_00895358(dep_008FA358, X.dep_00896BAC('CondNeg', dep_008FA358[F7]), F7);
    F8 := dep_00895358(dep_008FA360, X.dep_00896BAC('CondLogNext', dep_008FA360[F8]), F8);
    F9 := dep_00895358(dep_008FA360, X.dep_00896BAC('CondLogChildren', dep_008FA360[F9]), F9);
    dep_006160D8(X.dep_00896BAC('StackKey', FC));
    dep_00616118(X.dep_00896A8C('StackInd', F10));
    F14 := X.dep_00896A8C('ValInt', F14);
    F18 := X.dep_00896B1C('ValFloat', F18);
    F1C := X.dep_008967B4('ValBool', F1C);
    F20 := X.dep_00896BAC('ValStr', F20);
    N := X.dep_008959F8('Children');
    if N <> nil then F28.dep_00617CDC(N) else F28.dep_00617E74;
    Result := True;
  end else
    Result := False;
end;

end.
