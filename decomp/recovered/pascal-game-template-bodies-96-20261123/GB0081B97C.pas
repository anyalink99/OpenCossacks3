unit GB0081B97C;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TGLProc = procedure(X: Cardinal); stdcall;
PGLProc = ^TGLProc;
TCol = class(TObject)
  Pad0: array[0..$18-4-1] of Byte;
  F18: TVec4;
end;
TSt = class(TObject)
  F4: TVec4;
  Pad0: array[0..$66-$14-1] of Byte;
  F66: Boolean;
  Pad1: array[0..$70-$67-1] of Byte;
  F70: Integer;
  F74: Integer;
  F78: Integer;
end;
TSh = class(TObject)
  Pad0: array[0..$30-4-1] of Byte;
  F30: Boolean;
  Pad1: array[0..$C0-$31-1] of Byte;
  FC0: TSt;
  function dep_0085AAE4: Boolean;
  procedure dep_0085AB7C(M: Byte);
end;
TCtx = class;
TRci = record
  Pad0: array[0..$64-1] of Byte;
  F64: TCtx;
end;
TCtx = class(TObject)
  procedure dep_0088F7BC;
  procedure dep_0088F1B8(S: TSh; var P: TRci; O: TObject);
  procedure dep_0088F244(S: TSh; var P: TRci);
end;
TCam = class(TObject)
  Pad0: array[0..$181-4-1] of Byte;
  F181: Boolean;
  function dep_00818708: Boolean;
end;
TPass = class(TObject)
  Pad0: array[0..$CC-4-1] of Byte;
  FCC: TCam;
  procedure V000; virtual; abstract;
  procedure V004; virtual; abstract;
  procedure V008; virtual; abstract;
  procedure V00C; virtual; abstract;
  procedure V010; virtual; abstract;
  procedure V014; virtual; abstract;
  procedure V018; virtual; abstract;
  procedure V01C; virtual; abstract;
  procedure V020; virtual; abstract;
  procedure V024; virtual; abstract;
  procedure V028; virtual; abstract;
  procedure V02C; virtual; abstract;
  procedure V030; virtual; abstract;
  procedure V034; virtual; abstract;
  procedure V038; virtual; abstract;
  procedure V03C; virtual; abstract;
  procedure V040; virtual; abstract;
  procedure V044; virtual; abstract;
  procedure V048; virtual; abstract;
  procedure V04C; virtual; abstract;
  procedure V050; virtual; abstract;
  procedure V054; virtual; abstract;
  procedure V058; virtual; abstract;
  procedure V05C; virtual; abstract;
  procedure V060; virtual; abstract;
  procedure V064; virtual; abstract;
  procedure V068; virtual; abstract;
  procedure V06C; virtual; abstract;
  procedure V070; virtual; abstract;
  procedure V074; virtual; abstract;
  procedure V078; virtual; abstract;
  procedure V07C; virtual; abstract;
  procedure V080; virtual; abstract;
  procedure V084; virtual; abstract;
  procedure V088; virtual; abstract;
  procedure V08C; virtual; abstract;
  procedure V090; virtual; abstract;
  procedure V094; virtual; abstract;
  procedure V098(var P: TRci; B: Boolean; N: Integer); virtual; abstract;
  procedure dep_00811468(var P: TRci);
end;
TX = class(TObject)
  Pad0: array[0..$B4-4-1] of Byte;
  FB4: Integer;
  Pad1: array[0..$BD-$B8-1] of Byte;
  FBD: Boolean;
  Pad2: array[0..$E0-$BE-1] of Byte;
  FE0: TCol;
  Pad3: array[0..$190-$E4-1] of Byte;
  F190: TSh;
  F194, F198, F19C, F1A0, F1A4: TPass;
  Pad4: array[0..$1AC-$1A8-1] of Byte;
  F1AC: Integer;
  function dep_0081C014: Boolean;
  procedure dep_0081E438(var P: TRci);
  procedure dep_0081E7EC(var P: TRci);
  procedure dep_0081E9CC(var P: TRci);
  procedure sub_0081B97C(var P: TRci; B: Boolean; N: Integer);
end;
var dep_008FC87C: ^Integer;
procedure dep_004AFB6C(X: Cardinal); stdcall;
procedure dep_004AFB8C(X: Cardinal); stdcall;
implementation
function TSh.dep_0085AAE4: Boolean; begin Result := False; end;
procedure TSh.dep_0085AB7C(M: Byte); begin end;
procedure TCtx.dep_0088F7BC; begin end;
procedure TCtx.dep_0088F1B8(S: TSh; var P: TRci; O: TObject); begin end;
procedure TCtx.dep_0088F244(S: TSh; var P: TRci); begin end;
function TCam.dep_00818708: Boolean; begin Result := False; end;
procedure TPass.dep_00811468(var P: TRci); begin end;
function TX.dep_0081C014: Boolean; begin Result := False; end;
procedure TX.dep_0081E438(var P: TRci); begin end;
procedure TX.dep_0081E7EC(var P: TRci); begin end;
procedure TX.dep_0081E9CC(var P: TRci); begin end;
procedure dep_004AFB6C(X: Cardinal); stdcall; begin end;
procedure dep_004AFB8C(X: Cardinal); stdcall; begin end;
procedure TX.sub_0081B97C(var P: TRci; B: Boolean; N: Integer);
label Done;
begin
  {$B+}if dep_0081C014 and B then{$B-} if FBD or (F190.F30 and F190.dep_0085AAE4) then begin
    if (F190.F30 and F190.dep_0085AAE4) then
      with F190.FC0 do begin F70 := Self.F1AC; F66 := True; F78 := Self.FB4; F4 := Self.FE0.F18; end;
    dep_0081E438(P);
    P.F64.dep_0088F7BC;
    F194.V098(P, True, 1);
    dep_0081E7EC(P);
    if (F190.F30 and F190.dep_0085AAE4) then begin F190.dep_0085AB7C(0); P.F64.dep_0088F1B8(F190, P, Self); end;
    F198.V098(P, True, 1);
    if (F190.F30 and F190.dep_0085AAE4) then P.F64.dep_0088F244(F190, P);
    TGLProc(dep_008FC87C^ + 0)($84C3);
    dep_004AFB6C($DE1);
    TGLProc(dep_008FC87C^ + 0)($84C0);
    F19C.V098(P, True, 0);
    F1A0.V098(P, True, 0);
    TGLProc(dep_008FC87C^ + 0)($84C3);
    dep_004AFB8C($DE1);
    TGLProc(dep_008FC87C^ + 0)($84C0);
    if (F190.F30 and F190.dep_0085AAE4) then begin F190.dep_0085AB7C(1); P.F64.dep_0088F1B8(F190, P, Self); end;
    F1A4.V098(P, True, 1);
    if (F190.F30 and F190.dep_0085AAE4) then P.F64.dep_0088F244(F190, P);
    if F198.FCC.dep_00818708 then begin
      if (F190.F30 and F190.dep_0085AAE4) then begin
        if F198.FCC.F181 then F190.dep_0085AB7C(3) else F190.dep_0085AB7C(2);
        P.F64.dep_0088F1B8(F190, P, Self);
      end;
      F198.dep_00811468(P);
      if (F190.F30 and F190.dep_0085AAE4) then P.F64.dep_0088F244(F190, P);
    end;
    dep_0081E9CC(P);
    goto Done;
  end;
  begin
    if (F190.F30 and F190.dep_0085AAE4) then
      with F190.FC0 do begin F70 := Self.F1AC; F66 := False; F78 := Self.FB4; F4 := Self.FE0.F18; end;
    P.F64.dep_0088F7BC;
    F194.V098(P, True, 1);
    if (F190.F30 and F190.dep_0085AAE4) then begin F190.dep_0085AB7C(0); P.F64.dep_0088F1B8(F190, P, Self); end;
    F198.V098(P, True, 1);
    if (F190.F30 and F190.dep_0085AAE4) then P.F64.dep_0088F244(F190, P);
    F19C.V098(P, True, 0);
    F1A0.V098(P, True, 0);
    if (F190.F30 and F190.dep_0085AAE4) then begin F190.dep_0085AB7C(1); P.F64.dep_0088F1B8(F190, P, Self); end;
    F1A4.V098(P, True, 1);
    if (F190.F30 and F190.dep_0085AAE4) then P.F64.dep_0088F244(F190, P);
    if F198.FCC.dep_00818708 then begin
      if (F190.F30 and F190.dep_0085AAE4) then begin
        if F198.FCC.F181 then F190.dep_0085AB7C(3) else F190.dep_0085AB7C(2);
        P.F64.dep_0088F1B8(F190, P, Self);
      end;
      F198.dep_00811468(P);
      if (F190.F30 and F190.dep_0085AAE4) then P.F64.dep_0088F244(F190, P);
    end;
  end;
Done:
end;
end.
