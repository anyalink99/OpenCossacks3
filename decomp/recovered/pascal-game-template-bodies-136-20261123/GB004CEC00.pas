unit GB004CEC00;
interface
type
TM = record A: array[0..15] of Single; end;
TW50 = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TM;
  procedure dep_004D1950(const M: TM);
  procedure dep_004D19AC;
end;
TW5C = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TW50;
end;
TP = ^TPR;
TPR = record
  F0, F4: Integer;
  F8: Single;
  FC: Single;
  F10: Single;
  Pad0: array[0..$104-$14-1] of Byte;
  F104: Boolean;
end;
TPa = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Integer;
  F3C: set of 0..7;
  Pad1: array[0..$5C-$3D-1] of Byte;
  F5C: TW5C;
  Pad2: array[0..$A8-$60-1] of Byte;
  FA8: Byte;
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
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  function V19(P: TP): Integer; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36(P: TP); virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39(A, B: Integer; P: TP); virtual;
  function dep_004C9D90: Integer;
  procedure dep_004CEB38(const R: TPR; B, C: Boolean);
end;
TX = class(TPa)
  procedure sub_004CEC00(P: TP; B: Boolean; C: Boolean);
end;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFD54(P: Pointer); stdcall;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
procedure dep_004AFD4C; stdcall;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall;
procedure dep_004AFD7C(M: Integer); stdcall;
procedure dep_004AFBBC(N: Integer; P: Pointer); stdcall;
procedure dep_004AFC7C(N: Integer); stdcall;
implementation
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFD54(P: Pointer); stdcall; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFD7C(M: Integer); stdcall; begin end;
procedure dep_004AFBBC(N: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFC7C(N: Integer); stdcall; begin end;
procedure TW50.dep_004D1950(const M: TM); begin end;
procedure TW50.dep_004D19AC; begin end;
procedure TPa.V0; begin end; procedure TPa.V1; begin end; procedure TPa.V2; begin end; procedure TPa.V3; begin end;
procedure TPa.V4; begin end; procedure TPa.V5; begin end; procedure TPa.V6; begin end; procedure TPa.V7; begin end;
procedure TPa.V8; begin end; procedure TPa.V9; begin end; procedure TPa.V10; begin end; procedure TPa.V11; begin end;
procedure TPa.V12; begin end; procedure TPa.V13; begin end; procedure TPa.V14; begin end; procedure TPa.V15; begin end;
procedure TPa.V16; begin end; procedure TPa.V17; begin end; procedure TPa.V18; begin end;
function TPa.V19(P: TP): Integer; begin Result := 0; end;
procedure TPa.V20; begin end; procedure TPa.V21; begin end; procedure TPa.V22; begin end; procedure TPa.V23; begin end;
procedure TPa.V24; begin end; procedure TPa.V25; begin end; procedure TPa.V26; begin end; procedure TPa.V27; begin end;
procedure TPa.V28; begin end; procedure TPa.V29; begin end; procedure TPa.V30; begin end; procedure TPa.V31; begin end;
procedure TPa.V32; begin end; procedure TPa.V33; begin end; procedure TPa.V34; begin end; procedure TPa.V35; begin end;
procedure TPa.V36(P: TP); begin end;
procedure TPa.V37; begin end; procedure TPa.V38; begin end;
procedure TPa.V39(A, B: Integer; P: TP); begin end;
function TPa.dep_004C9D90: Integer; begin Result := 0; end;
procedure TPa.dep_004CEB38(const R: TPR; B, C: Boolean); begin end;
procedure TX.sub_004CEC00(P: TP; B: Boolean; C: Boolean);
var M: TM; SA: Pointer absolute Self;
begin
  if FA8 <> 0 then begin
    dep_004AFDCC;
    case FA8 of
      1: begin
        dep_004AFD54(@F5C.F50.F68);
        dep_004AFE74(P.F8, P.FC, P.F10);
      end;
      2: begin
        dep_004AFD4C;
        dep_004AFDEC(1, -1, -1);
      end;
    end;
    dep_004AFD7C(F38);
    dep_004AFBBC($BA6, @M);
    F5C.F50.dep_004D1950(M);
    try
      if B then begin
        if (0 in F3C) or P.F104 then V36(P)
        else dep_004AFC7C(V19(P));
      end;
      if C then V39(0, dep_004C9D90 - 1, P);
    finally
      F5C.F50.dep_004D19AC;
    end;
    dep_004AFDBC;
  end else
    dep_004CEB38(P^, B, C);
end;
end.
