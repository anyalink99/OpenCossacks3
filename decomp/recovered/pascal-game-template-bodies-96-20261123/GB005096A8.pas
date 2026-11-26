unit GB005096A8;
interface
type
TX = class;
TK = class(TObject)
  F4: Integer;
  F8: AnsiString;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  constructor Create(AOwner: TX); virtual; abstract;
  procedure w0; virtual; abstract;
  procedure w1; virtual; abstract;
  procedure w2; virtual; abstract;
  procedure w3; virtual; abstract;
  procedure v20(B: Pointer); virtual; abstract;
end;
TKC = class of TK;
TF = class(TObject)
  function dep_004F722C(const A: AnsiString): TKC;
end;
TG = class(TObject)
  procedure dep_004CFEF4;
  procedure dep_004CFEF8;
end;
TX = class(TObject)
  Pad: array[0..$5C-5] of Byte;
  F5C: TG;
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
  procedure v41; virtual; abstract;
  procedure v42; virtual; abstract;
  procedure v43; virtual; abstract;
  procedure vB0(N: TK); virtual; abstract;
  procedure vB4; virtual; abstract;
  procedure sub_005096A8(const A: AnsiString; B: Pointer);
end;
function dep_004F7094: TF;
implementation
function TF.dep_004F722C(const A: AnsiString): TKC; begin Result := nil; end;
procedure TG.dep_004CFEF4; begin end;
procedure TG.dep_004CFEF8; begin end;
function dep_004F7094: TF; begin Result := nil; end;
procedure TX.sub_005096A8(const A: AnsiString; B: Pointer);
var N: TK;
begin
  if A <> '' then begin
    N := dep_004F7094.dep_004F722C(A).Create(Self);
    N.F8 := A;
    vB0(N);
    try
      if F5C <> nil then F5C.dep_004CFEF4;
      N.v20(B);
      if F5C <> nil then F5C.dep_004CFEF8;
    finally
      N.Free;
    end;
    vB4;
  end;
end;
end.
