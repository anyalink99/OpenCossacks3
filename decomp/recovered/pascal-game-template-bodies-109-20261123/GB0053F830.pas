unit GB0053F830;
interface
type
TV3 = record X, Y, Z: Single; end;
TMat = array[0..15] of Single;
TGli = class(TObject) Pd: array[0..$8-5] of Byte; F8: Integer; end;
TF28 = class(TObject) function dep_0089DF30(I: Integer): TGli; end;
TEC = class(TObject) Pd: array[0..$28-5] of Byte; F28: TF28; end;
TTx = class(TObject) procedure dep_00540DF0(E: TEC; const S: WideString); end;
TC8 = class(TObject) F4, F5: Byte; end;
TGL = class(TObject)
  procedure dep_0088F0F0(B: Byte);
  procedure dep_0088FB78(A, B: Byte);
  procedure dep_0088FC8C(A, B: Integer);
end;
TP = class(TObject) Pd: array[0..$64-5] of Byte; F64: TGL; end;
TA0 = class(TObject) procedure dep_004EF810(const P); procedure dep_004EFAFC(const P); end;
TX = class(TObject)
  Pd: array[0..$A0-5] of Byte; FA0: TA0; Pd1: array[0..$AC-$A4-1] of Byte; FAC: AnsiString; FB0: WideString;
  Pd2: array[0..$C8-$B4-1] of Byte; FC8: TC8; FCC, FD0, FD4: Single; FD8: array[0..3] of Single; FE8: Boolean; Pd3: array[0..2] of Byte;
  FEC: TEC; FF0, FF4, FF8, FFC: Single;
  function dep_0053F6B0: Integer;
  function dep_0053F6D4: Boolean;
  function dep_0053F688(I: Integer): Single;
  function dep_0053F69C(I: Integer): Single;
  procedure dep_005400D4(var A, B: Integer);
  procedure sub_0053F830(P: TP);
end;
var dep_008FC308: Pointer;
function dep_0053EC18: TTx;
function dep_004A4910(P: Pointer; const M: TMat): TV3;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall;
procedure dep_004AFDE4(A, X, Y, Z: Single); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
procedure dep_004AFBBC(N: Integer; P: Pointer); stdcall;
procedure dep_004AFDD4(X, Y: Single); stdcall;
procedure dep_004AFC74(W, H: Integer; X0, Y0, XM, YM: Single; B: Pointer); stdcall;
procedure dep_004AFC7C(L: Integer); stdcall;
implementation
function dep_0053EC18: TTx; begin Result := nil; end;
function dep_004A4910(P: Pointer; const M: TMat): TV3; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFDE4(A, X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFBBC(N: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFDD4(X, Y: Single); stdcall; begin end;
procedure dep_004AFC74(W, H: Integer; X0, Y0, XM, YM: Single; B: Pointer); stdcall; begin end;
procedure dep_004AFC7C(L: Integer); stdcall; begin end;
function TF28.dep_0089DF30(I: Integer): TGli; begin Result := nil; end;
procedure TTx.dep_00540DF0(E: TEC; const S: WideString); begin end;
procedure TGL.dep_0088F0F0(B: Byte); begin end;
procedure TGL.dep_0088FB78(A, B: Byte); begin end;
procedure TGL.dep_0088FC8C(A, B: Integer); begin end;
procedure TA0.dep_004EF810(const P); begin end;
procedure TA0.dep_004EFAFC(const P); begin end;
function TX.dep_0053F6B0: Integer; begin Result := 0; end;
function TX.dep_0053F6D4: Boolean; begin Result := False; end;
function TX.dep_0053F688(I: Integer): Single; begin Result := 0; end;
function TX.dep_0053F69C(I: Integer): Single; begin Result := 0; end;
procedure TX.dep_005400D4(var A, B: Integer); begin end;
procedure TX.sub_0053F830(P: TP);
var L8, L10: Integer;
  function dep_0053F788(const S: WideString; From: Integer): Single;
  begin Result := FD4 + L8 + Integer(P) + L10; end;
  function dep_0053F6E0(const S: AnsiString; From: Integer): Single;
  begin Result := FD4 + L8 + Integer(P) + L10; end;
var L14, L18, L1C, L20: Single; M: TMat; V: TV3; I, C: Integer;
begin
if dep_0053F6B0 <= 0 then Exit;
L20 := FD4 + FF4;
dep_004AFDCC;
dep_005400D4(L8, L10);
if FCC <> 0 then dep_004AFDEC(FCC, 1, 1);
if FD0 <> 0 then dep_004AFDE4(FD0, 0, 0, 1);
if (FD4 <> 0) and not FE8 then begin
L1C := FD4 * 96 / 72;
dep_004AFDEC(L1C, L1C, 1);
end;
FA0.dep_004EF810(Pointer(P)^);
P.F64.dep_0088F0F0(2);
P.F64.dep_0088F0F0(0);
P.F64.dep_0088FB78(6, 7);
P.F64.dep_0088FC8C($408, $1602);
dep_004AFCA4(@FD8);
dep_004AFE74(FFC, FF8, 0);
if FC8.F5 <> 0 then begin
 if dep_0053F6D4 then L18 := dep_0053F688(0) else L18 := dep_0053F69C(0);
 case FC8.F5 of
  0: dep_004AFE74(0, -FD4, 0);
  2: dep_004AFE74(0, -FD4 + L18, 0);
  1: dep_004AFE74(0, -FD4 + L18 * 0.5, 0);
 end;
end else dep_004AFE74(0, -FD4, 0);
dep_004AFDCC;
if dep_0053F6D4 then begin
 if FC8.F4 <> 0 then begin
  L14 := dep_0053F788(FB0, 1);
  case FC8.F4 of
   1: dep_004AFE74(-L14 * 0.5, 0, 0);
   2: dep_004AFE74(-L14, 0, 0);
  end;
 end;
 if FE8 then begin
  dep_004AFBBC($BA6, @M);
  V := dep_004A4910(dep_008FC308, M);
  if V.X < 0 then begin
   dep_004AFDD4(-(V.X - 1), 0);
   dep_004AFC74(0, 0, 0, 0, V.X + 1, 0, nil);
  end else dep_004AFDD4(0, 0);
 end;
 for I := 1 to Length(FB0) do begin
  C := Ord(FB0[I]);
  if C = 13 then begin
   dep_004AFDBC;
   dep_004AFE74(0, -L20, 0);
   dep_004AFDCC;
   if FC8.F4 <> 0 then begin
    L14 := dep_0053F788(FB0, I + 1);
    case FC8.F4 of
     1: dep_004AFE74(-L14 * 0.5, 0, 0);
     2: dep_004AFE74(-L14, 0, 0);
    end;
   end;
   if FE8 then begin
    dep_004AFBBC($BA6, @M);
    V := dep_004A4910(dep_008FC308, M);
    if V.X < 0 then begin
     dep_004AFDD4(-(V.X - 1), 0);
     dep_004AFC74(0, 0, 0, 0, V.X + 1, 0, nil);
    end else dep_004AFDD4(0, 0);
   end;
  end else if C <> 10 then begin
   if (FEC.F28.dep_0089DF30(C - L8) = nil) or (FEC.F28.dep_0089DF30(C - L8).F8 = 0) then
    dep_0053EC18.dep_00540DF0(FEC, FB0);
   if FF0 <> 0 then dep_004AFC74(0, 0, 0, 0, FF0, 0, nil);
   dep_004AFC7C(FEC.F28.dep_0089DF30(C - L8).F8);
  end;
 end;
end else begin
 if FC8.F4 <> 0 then begin
  L14 := dep_0053F6E0(FAC, 1);
  case FC8.F4 of
   1: dep_004AFE74(-L14 * 0.5, 0, 0);
   2: dep_004AFE74(-L14, 0, 0);
  end;
 end;
 if FE8 then begin
  dep_004AFBBC($BA6, @M);
  V := dep_004A4910(dep_008FC308, M);
  if V.X < 0 then begin
   dep_004AFDD4(-(V.X - 1), 0);
   dep_004AFC74(0, 0, 0, 0, V.X + 1, 0, nil);
  end else dep_004AFDD4(0, 0);
 end;
 for I := 1 to Length(FAC) do begin
  C := Ord(FAC[I]);
  if C = 13 then begin
   dep_004AFDBC;
   dep_004AFE74(0, -L20, 0);
   dep_004AFDCC;
   if FC8.F4 <> 0 then begin
    L14 := dep_0053F6E0(FAC, I + 1);
    case FC8.F4 of
     1: dep_004AFE74(-L14 * 0.5, 0, 0);
     2: dep_004AFE74(-L14, 0, 0);
    end;
   end;
   if FE8 then begin
    dep_004AFBBC($BA6, @M);
    V := dep_004A4910(dep_008FC308, M);
    if V.X < 0 then begin
     dep_004AFDD4(-(V.X - 1), 0);
     dep_004AFC74(0, 0, 0, 0, V.X + 1, 0, nil);
    end else dep_004AFDD4(0, 0);
   end;
  end else if C <> 10 then begin
   if (FEC.F28.dep_0089DF30(C - L8) = nil) or (FEC.F28.dep_0089DF30(C - L8).F8 = 0) then
    dep_0053EC18.dep_00540DF0(FEC, FAC);
   if FF0 <> 0 then dep_004AFC74(0, 0, 0, 0, FF0, 0, nil);
   dep_004AFC7C(FEC.F28.dep_0089DF30(C - L8).F8);
  end;
 end;
end;
dep_004AFDBC;
FA0.dep_004EFAFC(Pointer(P)^);
dep_004AFDBC;
end;
end.
