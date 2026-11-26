unit GB0051D594;
interface
type
TR = class(TObject)
  Pad: array[0..$2C-5] of Byte;
  F2C: Byte;
  Pad2: array[0..6] of Byte;
  F34, F38, F3C: Integer;
end;
TF = class(TObject)
  procedure v0; virtual;
  procedure v4; virtual;
  procedure v8; virtual;
  procedure vC; virtual;
  procedure v10; virtual;
  procedure v14; virtual;
  procedure v18; virtual;
  procedure v1C; virtual;
  procedure v20; virtual;
  procedure v24; virtual;
  procedure v28; virtual;
  procedure v2C; virtual;
  procedure v30; virtual;
  procedure v34; virtual;
  procedure v38; virtual;
  function v3C(const P: AnsiString; Q: Pointer; A, B, C: Integer): TR; virtual;
end;
TX = class(TObject)
  Pad: array[0..$68-5] of Byte;
  F68: TF;
  function dep_0051FCB0(const S: AnsiString): TR;
  procedure dep_005203DC(R: TR);
  function sub_0051D594(const P: AnsiString; Q: Pointer; A, B, C: Integer): TR;
end;
procedure dep_00517FF0(A, B, C: Integer; X: Integer; var S: AnsiString);
implementation
procedure TF.v0; begin end;
procedure TF.v4; begin end;
procedure TF.v8; begin end;
procedure TF.vC; begin end;
procedure TF.v10; begin end;
procedure TF.v14; begin end;
procedure TF.v18; begin end;
procedure TF.v1C; begin end;
procedure TF.v20; begin end;
procedure TF.v24; begin end;
procedure TF.v28; begin end;
procedure TF.v2C; begin end;
procedure TF.v30; begin end;
procedure TF.v34; begin end;
procedure TF.v38; begin end;
function TF.v3C(const P: AnsiString; Q: Pointer; A, B, C: Integer): TR; begin Result := nil; end;
function TX.dep_0051FCB0(const S: AnsiString): TR; begin Result := nil; end;
procedure TX.dep_005203DC(R: TR); begin end;
procedure dep_00517FF0(A, B, C: Integer; X: Integer; var S: AnsiString); begin end;
function TX.sub_0051D594(const P: AnsiString; Q: Pointer; A, B, C: Integer): TR;
var S: AnsiString;
begin
  if P <> '' then
    Result := dep_0051FCB0(P)
  else begin
    dep_00517FF0(A, B, C, 0, S);
    Result := dep_0051FCB0(S);
  end;
  if (Result = nil) or (Result.F2C <> 6) or (C <> Result.F3C) or (A <> Result.F34) or (B <> Result.F38) then begin
    Result := F68.v3C(P, Q, A, B, C);
    if Result <> nil then dep_005203DC(Result);
  end;
end;
end.
