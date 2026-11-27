unit GB006B3FC0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TF44 = class(TObject)
  procedure dep_00890D00(const V: TVec3);
end;
TT = class;
TR = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TT;
  Pad10: array[0..$44-$10-1] of Byte;
  F44: TF44;
  Pad48: array[0..$A8-$48-1] of Byte;
  FA8: AnsiString;
  procedure dep_0080A294(F: Single);
end;
TTB = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v15; virtual; abstract;
  procedure v16; virtual; abstract;
  procedure v17; virtual; abstract;
  procedure v18; virtual; abstract;
  procedure v19; virtual; abstract;
  procedure v20; virtual; abstract;
  procedure v21; virtual; abstract;
  procedure v22; virtual; abstract;
  procedure v23; virtual; abstract;
  procedure v24; virtual; abstract;
  procedure v25; virtual; abstract;
  procedure v26; virtual; abstract;
  procedure v27; virtual; abstract;
  procedure v28; virtual; abstract;
  procedure v29; virtual; abstract;
  procedure v30; virtual; abstract;
  procedure v31; virtual; abstract;
  procedure v32; virtual; abstract;
  procedure v33; virtual; abstract;
  procedure v34; virtual; abstract;
  procedure v35; virtual; abstract;
  procedure v36; virtual; abstract;
  procedure v37; virtual; abstract;
  procedure v38; virtual; abstract;
  procedure v39; virtual; abstract;
  procedure v40; virtual; abstract;
  procedure V41(P: Pointer); virtual; abstract;
end;
TT = class(TTB)
  Pad0: array[0..$44-5] of Byte;
  F44: Pointer;
  Pad48: array[0..$D8-$48-1] of Byte;
  FD8: TR;
  procedure V41(P: Pointer); override;
end;
TM = class(TObject)
  function dep_0080C680(X: Integer): TR;
  function dep_0080C5D0: TR;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: Pointer;
  function dep_00706090(Y: Integer): TT;
end;
function dep_00705944: TG;
function dep_00710220(P: Pointer): TM;
function dep_004A2144(A, B, C: Single): TVec3;
function sub_006B3FC0(A1, A2, A3: Integer; const S: AnsiString; X: Integer; F1, F2, F3: Single; Y: Integer): TR;
implementation
procedure TT.V41(P: Pointer); begin end;
procedure TF44.dep_00890D00(const V: TVec3); begin end;
procedure TR.dep_0080A294(F: Single); begin end;
function TM.dep_0080C680(X: Integer): TR; begin Result := nil; end;
function TM.dep_0080C5D0: TR; begin Result := nil; end;
function TG.dep_00706090(Y: Integer): TT; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_00710220(P: Pointer): TM; begin Result := nil; end;
function dep_004A2144(A, B, C: Single): TVec3; begin end;
function sub_006B3FC0(A1, A2, A3: Integer; const S: AnsiString; X: Integer; F1, F2, F3: Single; Y: Integer): TR;
var T: TT;
begin
  if X <> 0 then
    Result := dep_00710220(dep_00705944.F4C).dep_0080C680(X)
  else
    Result := dep_00710220(dep_00705944.F4C).dep_0080C5D0;
  if Result <> nil then begin
    if S <> '' then
      Result.FA8 := S;
    Result.dep_0080A294(F1);
    Result.F44.dep_00890D00(dep_004A2144(F3, 0, F2));
    if Y <> 0 then begin
      T := dep_00705944.dep_00706090(Y);
      if T <> nil then begin
        T.FD8 := Result;
        Result.FC := T;
        T.V41(T.F44);
      end;
    end;
  end;
end;
end.
