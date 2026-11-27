unit GB007D31F8;
interface
type
TAff = record X, Y, Z: Single; end;
PAff = ^TAff;
TPosObj = class(TObject)
  function dep_00890D28: TAff;
end;
TFAC = class(TObject)
  procedure dep_007BFDCC(P: TObject; N: Integer);
end;
TF198 = class(TObject)
  procedure dep_0082BC70;
end;
TF8 = class(TObject)
  Pad: array[0..$44-5] of Byte;
  F44: TPosObj;
  Pad2: array[0..$54-$48-1] of Byte;
  F54: set of 0..7;
  Pad3: array[0..$AC-$55-1] of Byte;
  FAC: TFAC;
  Pad4: array[0..$198-$B0-1] of Byte;
  F198: TF198;
  F19C: Boolean;
  procedure w0; virtual;
  procedure w1; virtual;
  procedure w2; virtual;
  procedure w3; virtual;
  procedure w4; virtual;
  procedure w5; virtual;
  procedure w6; virtual;
  procedure w7; virtual;
  procedure w8; virtual;
  procedure w9; virtual;
  procedure w10; virtual;
  procedure w11; virtual;
  procedure w12; virtual;
  procedure w13; virtual;
  procedure w14; virtual;
  procedure w15; virtual;
  procedure w16; virtual;
  procedure w17; virtual;
  procedure w18; virtual;
  procedure w19; virtual;
  procedure w20; virtual;
  procedure w21; virtual;
  procedure w22; virtual;
  procedure w23; virtual;
  procedure w24; virtual;
  procedure w25; virtual;
  procedure w26; virtual;
  procedure w27; virtual;
  procedure w28; virtual;
  procedure w29; virtual;
  procedure w30; virtual;
  procedure w31; virtual;
  procedure w32; virtual;
  procedure w33; virtual;
  procedure w34; virtual;
  procedure w35; virtual;
  procedure w36; virtual;
  procedure w37; virtual;
  procedure w38; virtual;
  procedure w39; virtual;
  procedure w40; virtual;
  procedure vA4(P: TPosObj); virtual;
  function dep_007CC45C: TAff;
  procedure dep_007CA310(P: TObject);
  procedure dep_007CA4F8(P: Integer);
end;
TItem = class(TObject)
  F4: TAff;
  F10: Integer;
end;
TF0C = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Cardinal): TItem;
end;
TG6C = class(TObject)
  procedure dep_00733230(P: TF8);
end;
TGame = class(TObject)
  Pad: array[0..$6C-5] of Byte;
  F6C: TG6C;
end;
TU = class(TObject)
  F4: Integer;
  F8: TF8;
  F0C: TF0C;
  Pad: array[0..$1C-$10-1] of Byte;
  F1C: Boolean;
  F20: TAff;
  F2C: Integer;
  F30: Single;
  F34: Integer;
  F38, F3C, F40: Single;
  F44: Cardinal;
  F48: Byte;
  Pad2: array[0..$54-$49-1] of Byte;
  F54: Single;
  Pad3: array[0..$64-$58-1] of Byte;
  F64, F68: Pointer; F6C, F70, F74: Integer;
  Pad4: array[0..$E4-$78-1] of Byte;
  FE4: Single;
  Pad5: array[0..$168-$E8-1] of Byte;
  F168: Boolean;
  Pad6: array[0..$174-$169-1] of Byte;
  F174: Integer;
  procedure dep_007D0910(A: Single);
  procedure dep_007D0AD4(S: Single; D: Double);
  procedure dep_007D09E4(var D: Double);
  function dep_007D1E2C: Cardinal;
  function dep_007D1E28: Cardinal;
  procedure dep_007D23CC(B: Boolean);
  function dep_007D20D0: Integer;
  procedure dep_007D31D0;
  procedure dep_007D1AA0(B: Byte);
  function dep_007D3060: Integer;
  procedure dep_007D1D34(A: Integer);
  procedure dep_007D6968(A: Integer);
  procedure sub_007D31F8(DT: Double);
end;
var
  dep_008FC308: PAff;
  dep_008FC428: ^Single;
  dep_008FC414: ^TGame;
procedure dep_004A21B4(var D: TAff; const S: TAff);
function dep_005103E0(const A, B: TAff): Single;
function dep_004A64E4(A: Single): Single;
function dep_004A3C30(const V: TAff; A: Single): TAff;
function dep_004A3308(const A: TAff): TAff;
function dep_004A368C(const A: TAff; S: Single): TAff;
function dep_004A2338(const A, B: TAff): TAff;
function dep_004A2504(const A, B: TAff): TAff;
function dep_004A2520(const A, B: TAff): TAff;
procedure dep_004A328C(var A: TAff);
function dep_0050FD4C(const A: TAff; var B: TAff): Boolean;
function dep_004A3528(const A, B: TAff): Single;
function dep_004A6E64(A, B, C: Single): Single;
function dep_004A2A60(const A, B: TAff): TAff;
function dep_004A67B8(A: Single): Single;
function dep_004A6520(A: Single): Single;
function dep_004A6A5C(A: Single): Integer;
implementation
function TPosObj.dep_00890D28: TAff; begin end;
procedure TFAC.dep_007BFDCC(P: TObject; N: Integer); begin end;
procedure TF198.dep_0082BC70; begin end;
procedure TF8.w0; begin end; procedure TF8.w1; begin end; procedure TF8.w2; begin end; procedure TF8.w3; begin end;
procedure TF8.w4; begin end; procedure TF8.w5; begin end; procedure TF8.w6; begin end; procedure TF8.w7; begin end;
procedure TF8.w8; begin end; procedure TF8.w9; begin end; procedure TF8.w10; begin end; procedure TF8.w11; begin end;
procedure TF8.w12; begin end; procedure TF8.w13; begin end; procedure TF8.w14; begin end; procedure TF8.w15; begin end;
procedure TF8.w16; begin end; procedure TF8.w17; begin end; procedure TF8.w18; begin end; procedure TF8.w19; begin end;
procedure TF8.w20; begin end; procedure TF8.w21; begin end; procedure TF8.w22; begin end; procedure TF8.w23; begin end;
procedure TF8.w24; begin end; procedure TF8.w25; begin end; procedure TF8.w26; begin end; procedure TF8.w27; begin end;
procedure TF8.w28; begin end; procedure TF8.w29; begin end; procedure TF8.w30; begin end; procedure TF8.w31; begin end;
procedure TF8.w32; begin end; procedure TF8.w33; begin end; procedure TF8.w34; begin end; procedure TF8.w35; begin end;
procedure TF8.w36; begin end; procedure TF8.w37; begin end; procedure TF8.w38; begin end; procedure TF8.w39; begin end;
procedure TF8.w40; begin end;
procedure TF8.vA4(P: TPosObj); begin end;
function TF8.dep_007CC45C: TAff; begin end;
procedure TF8.dep_007CA310(P: TObject); begin end;
procedure TF8.dep_007CA4F8(P: Integer); begin end;
function TF0C.dep_0089DF30(I: Cardinal): TItem; begin Result := nil; end;
procedure TG6C.dep_00733230(P: TF8); begin end;
procedure TU.dep_007D0910(A: Single); begin end;
procedure TU.dep_007D0AD4(S: Single; D: Double); begin end;
procedure TU.dep_007D09E4(var D: Double); begin end;
function TU.dep_007D1E2C: Cardinal; begin Result := 0; end;
function TU.dep_007D1E28: Cardinal; begin Result := 0; end;
procedure TU.dep_007D23CC(B: Boolean); begin end;
function TU.dep_007D20D0: Integer; begin Result := 0; end;
procedure TU.dep_007D31D0; begin end;
procedure TU.dep_007D1AA0(B: Byte); begin end;
function TU.dep_007D3060: Integer; begin Result := 0; end;
procedure TU.dep_007D1D34(A: Integer); begin end;
procedure TU.dep_007D6968(A: Integer); begin end;
procedure dep_004A21B4(var D: TAff; const S: TAff); begin end;
function dep_005103E0(const A, B: TAff): Single; begin Result := 0; end;
function dep_004A64E4(A: Single): Single; begin Result := 0; end;
function dep_004A3C30(const V: TAff; A: Single): TAff; begin end;
function dep_004A3308(const A: TAff): TAff; begin end;
function dep_004A368C(const A: TAff; S: Single): TAff; begin end;
function dep_004A2338(const A, B: TAff): TAff; begin end;
function dep_004A2504(const A, B: TAff): TAff; begin end;
function dep_004A2520(const A, B: TAff): TAff; begin end;
procedure dep_004A328C(var A: TAff); begin end;
function dep_0050FD4C(const A: TAff; var B: TAff): Boolean; begin Result := False; end;
function dep_004A3528(const A, B: TAff): Single; begin Result := 0; end;
function dep_004A6E64(A, B, C: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A, B: TAff): TAff; begin end;
function dep_004A67B8(A: Single): Single; begin Result := 0; end;
function dep_004A6520(A: Single): Single; begin Result := 0; end;
function dep_004A6A5C(A: Single): Integer; begin Result := 0; end;

procedure TU.sub_007D31F8(DT: Double);
var D4, D8: Single; Rem: Double; Cnt: Integer; Done: Boolean; L1C, L20, L24, L28: Single;
  Moved: Boolean;
  V34, L40, L4C, L58, L64, L70, L7C, L88, L94: TAff;
begin
  Moved := False;
  Rem := DT + FE4;
  FE4 := 0;
  Done := False;
  while (F48 <> 0) and (Rem > dep_008FC428^) and not Done and ((F44 < F0C.FC) or (F1C = True)) do begin
    Moved := True;
    dep_004A21B4(V34, F8.F44.dep_00890D28);
    V34.Y := 0;
    L40 := F20;
    L40.Y := 0;
    D8 := dep_005103E0(L40, V34);
    L20 := (F30 / F2C) / (dep_004A64E4(F38) / F34);
    L70 := F8.dep_007CC45C;
    L70.Y := 0;
    L94 := dep_004A3C30(L70, 1.5707963705062866);
    dep_004A3308(L94);
    L94 := dep_004A368C(L94, L20);
    L7C := dep_004A2338(F8.F44.dep_00890D28, L94);
    L7C.Y := 0;
    L24 := dep_005103E0(F20, L7C) - F3C;
    L88 := dep_004A2504(F8.F44.dep_00890D28, L94);
    L88.Y := 0;
    L28 := dep_005103E0(F20, L88) - F3C;
    L58 := dep_004A2520(F20, F8.F44.dep_00890D28);
    L58.Y := 0;
    L64 := F8.dep_007CC45C;
    L64.Y := 0;
    dep_004A328C(L64);
    if dep_0050FD4C(L58, dep_008FC308^) then L58 := L64;
    L1C := dep_004A6E64(dep_004A3528(L58, L64), -1, 1);
    if (L24 < L20) or (L28 < L20) then begin
      if dep_004A2A60(L58, L64).Y > 0 then dep_007D0910(dep_004A6520(dep_004A67B8(L1C)))
      else dep_007D0910(-dep_004A6520(dep_004A67B8(L1C)));
    end else if L1C < F40 then begin
      if dep_004A2A60(L58, L64).Y > 0 then dep_007D0AD4(1, Rem)
      else dep_007D0AD4(-1, Rem);
    end else begin
      if dep_004A2A60(L58, L64).Y > 0 then dep_007D0910(dep_004A6520(dep_004A67B8(L1C)))
      else dep_007D0910(-dep_004A6520(dep_004A67B8(L1C)));
    end;
    dep_007D09E4(Rem);
    dep_004A21B4(V34, F8.F44.dep_00890D28);
    V34.Y := 0;
    L40 := F20;
    L40.Y := 0;
    D4 := dep_005103E0(L40, V34);
    if F0C.FC > 0 then L4C := F0C.dep_0089DF30(dep_007D1E2C).F4
    else L4C := F20;
    L4C.Y := 0;
    if (D8 > F54) and not (D4 > F54) and not F1C and (F64 <> nil) then
      if ((dep_005103E0(L4C, V34) < F54) and (dep_007D1E2C = F44)) or
         ((dep_005103E0(L40, V34) < F54) and (F0C.dep_0089DF30(F44).F10 > 0)) then
        F8.dep_007CA310(TObject(F64));
    D4 := dep_005103E0(F20, V34);
    if not (D4 > F3C) then begin
      if F1C then begin
        dep_007D23CC(False);
        if F68 <> nil then begin
          F8.dep_007CA310(TObject(F68));
          Done := True;
        end;
      end else if (D8 > F3C) or (F48 <> 5) then begin
        if (F0C.dep_0089DF30(F44).F10 <> 0) and (F74 <> 0) then begin
          F8.dep_007CA4F8(dep_007D20D0);
          Done := True;
        end;
        case F48 of
        1: if dep_007D1E2C = F44 then dep_007D31D0;
        3: if dep_007D1E2C = F44 then dep_007D1AA0(4);
        4: if dep_007D1E28 = F44 then dep_007D1AA0(3);
        end;
        Cnt := dep_004A6A5C(F0C.dep_0089DF30(F44).F10);
        dep_007D1D34(dep_007D3060);
        if F8.FAC <> nil then begin
          if Cnt <> 0 then F8.FAC.dep_007BFDCC(F8, Cnt);
          dep_008FC414^.F6C.dep_00733230(F8);
        end;
      end else begin
        Rem := 0;
        Break;
      end;
    end;
    if F168 then dep_007D6968(F174);
  end;
  if Moved or (4 in F8.F54) then
    with F8 do begin
      if F19C then F198.dep_0082BC70;
      vA4(F44);
    end;
  FE4 := Rem;
end;
end.
