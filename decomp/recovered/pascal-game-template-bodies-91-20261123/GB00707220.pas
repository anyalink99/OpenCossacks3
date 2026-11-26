unit GB00707220;
interface
type
TSet = set of (e0, e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11, e12, e13, e14, e15, e16, e17, e18, e19, e20, e21, e22, e23, e24, e25, e26, e27, e28, e29, e30, e31);
TR = class(TObject)
end;
TQ = class(TObject)
  procedure dep_00517FF0(Y: Integer; Z: TR; P: Integer; var S: AnsiString);
end;
TL = class(TObject)
  procedure dep_0089DD90(X: TR);
end;
TB = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  function dep_0051FCB0(const S: AnsiString): TR;
end;
TCtx = class(TB)
  function W15(const S: AnsiString; T: TSet; Q: TQ; Y: Integer; Z: TR): TR; virtual;
end;
TV = class(TB)
  Pad0: array[0..$88-5] of Byte;
  F88: TL;
  function V15(const S: AnsiString; Q: TQ; Y: Integer; Z: TR): TR; virtual;
  function dep_00706C9C(const A: AnsiString; var S1, S2: AnsiString; var N: Integer): Integer;
  function dep_0070715C(N, K: Integer): Integer;
  function dep_0070716C(N, K: Integer): TQ;
  function dep_00707178(N, K: Integer): Integer;
  function sub_00707220(const A: AnsiString; C: TCtx): TR;
end;
function dep_0051F588(const S: AnsiString): TR;
function dep_00518340(const S: AnsiString): AnsiString;
function dep_008CECB0(const S: AnsiString): AnsiString;
implementation
procedure TQ.dep_00517FF0(Y: Integer; Z: TR; P: Integer; var S: AnsiString); begin end;
procedure TL.dep_0089DD90(X: TR); begin end;
procedure TB.V0; begin end;
procedure TB.V1; begin end;
procedure TB.V2; begin end;
procedure TB.V3; begin end;
procedure TB.V4; begin end;
procedure TB.V5; begin end;
procedure TB.V6; begin end;
procedure TB.V7; begin end;
procedure TB.V8; begin end;
procedure TB.V9; begin end;
procedure TB.V10; begin end;
procedure TB.V11; begin end;
procedure TB.V12; begin end;
procedure TB.V13; begin end;
procedure TB.V14; begin end;
function TB.dep_0051FCB0(const S: AnsiString): TR; begin Result := nil; end;
function TCtx.W15(const S: AnsiString; T: TSet; Q: TQ; Y: Integer; Z: TR): TR; begin Result := nil; end;
function TV.V15(const S: AnsiString; Q: TQ; Y: Integer; Z: TR): TR; begin Result := nil; end;
function TV.dep_00706C9C(const A: AnsiString; var S1, S2: AnsiString; var N: Integer): Integer; begin Result := 0; end;
function TV.dep_0070715C(N, K: Integer): Integer; begin Result := 0; end;
function TV.dep_0070716C(N, K: Integer): TQ; begin Result := nil; end;
function TV.dep_00707178(N, K: Integer): Integer; begin Result := 0; end;
function dep_0051F588(const S: AnsiString): TR; begin Result := nil; end;
function dep_00518340(const S: AnsiString): AnsiString; begin end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin end;
function TV.sub_00707220(const A: AnsiString; C: TCtx): TR;
var AA: Pointer absolute A; N: Integer; S1, S2, S3: AnsiString; X: TR; K: Integer;
begin
  K := dep_00706C9C(A, S1, S2, N);
  Result := dep_0051F588(S2);
  Result := Result;
  Result := Result;
  if Result = nil then
    if C = nil then Result := dep_0051FCB0(dep_00518340(S2))
    else Result := C.dep_0051FCB0(dep_00518340(S2));
  if (Result = nil) and (dep_0070715C(N, K) > 0) then
    Result := sub_00707220(S2, C);
  if (Result <> nil) and (dep_0070715C(N, K) > 0) then begin
    dep_0070716C(N, K).dep_00517FF0(dep_00707178(N, K), Result, 0, S3);
    if C = nil then begin
      X := dep_0051FCB0(S3);
      if X = nil then begin
        X := V15(S3, dep_0070716C(N, K), dep_00707178(N, K), Result);
        if X <> nil then F88.dep_0089DD90(X)
        else dep_008CECB0('GetOrCreateTypeBase() - failed to create array: ' + S3);
      end;
    end else begin
      X := C.dep_0051FCB0(S3);
      if X = nil then begin
        X := C.W15(S3, [], dep_0070716C(N, K), dep_00707178(N, K), Result);
        if X = nil then dep_008CECB0('GetOrCreateTypeBase() - failed to create array: ' + S3);
      end;
    end;
    Result := X;
  end;
end;
end.
