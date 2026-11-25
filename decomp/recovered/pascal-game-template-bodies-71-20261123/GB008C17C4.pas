//sym TV008C17C4.sub_008C17C4
//extra u/gc8c17c4.pas
unit GB008C17C4;
{$G+}
interface
uses GC008C17C4;
type
TFB = class(TObject)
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
procedure V19; virtual;
  function V20: Boolean; virtual;
  procedure V21; virtual; procedure V22; virtual; procedure V23; virtual; procedure V24; virtual;
  procedure V25(B: Boolean); virtual;
  procedure V26; virtual; procedure V27; virtual; procedure V28; virtual; procedure V29; virtual;
  procedure V30; virtual; procedure V31; virtual; procedure V32; virtual; procedure V33; virtual;
  procedure V34; virtual; procedure V35; virtual; procedure V36; virtual; procedure V37; virtual;
  procedure V38; virtual; procedure V39; virtual; procedure V40; virtual; procedure V41; virtual;
  procedure V42; virtual; procedure V43; virtual; procedure V44; virtual; procedure V45; virtual;
  procedure V46; virtual; procedure V47; virtual; procedure V48; virtual;
  procedure V49; virtual;
  function V50: Boolean; virtual;
  procedure V51; virtual; procedure V52; virtual; procedure V53; virtual; procedure V54; virtual;
  procedure V55; virtual; procedure V56; virtual; procedure V57; virtual; procedure V58; virtual;
  function V59: Integer; virtual;
  procedure dep_00478FCC;
  procedure dep_00479174;
  procedure dep_0048BD94;
  procedure dep_00475C58(B: Boolean);
end;
TF = class(TFB)
  Pad0: array[0..82] of Byte;
  F57: Boolean;
  Pad1: array[0..667] of Byte;
  F2F4: set of 0..7;
  procedure dep_008C8A78(A, B: Single);
  procedure dep_008C8AB8(A, B: Single);
end;
TX = class(TObject)
  function dep_008C3B18(P: TObject): TX;
  function dep_008C3AB8(P: TObject): TX;
  procedure dep_008C3C0C;
  procedure dep_008C3CD4;
  procedure dep_008C3A10;
end;
TV008C17C4 = class(TFB)
  Pad0: array[0..795] of Byte;
  F320: TFB;
  F324: TFB;
  Pad1: array[0..7] of Byte;
  F330: TObject;
  procedure sub_008C17C4(X: TX);
end;
function dep_008C39D0: TF;
implementation
procedure TFB.V0; begin end;
procedure TFB.V1; begin end;
procedure TFB.V2; begin end;
procedure TFB.V3; begin end;
procedure TFB.V4; begin end;
procedure TFB.V5; begin end;
procedure TFB.V6; begin end;
procedure TFB.V7; begin end;
procedure TFB.V8; begin end;
procedure TFB.V9; begin end;
procedure TFB.V10; begin end;
procedure TFB.V11; begin end;
procedure TFB.V12; begin end;
procedure TFB.V13; begin end;
procedure TFB.V14; begin end;
procedure TFB.V15; begin end;
procedure TFB.V16; begin end;
procedure TFB.V17; begin end;
procedure TFB.V18; begin end;
procedure TFB.V19; begin end;
function TFB.V20: Boolean; begin Result := False; end;
procedure TFB.V21; begin end; procedure TFB.V22; begin end; procedure TFB.V23; begin end; procedure TFB.V24; begin end;
procedure TFB.V25(B: Boolean); begin end;
procedure TFB.V26; begin end; procedure TFB.V27; begin end; procedure TFB.V28; begin end; procedure TFB.V29; begin end;
procedure TFB.V30; begin end; procedure TFB.V31; begin end; procedure TFB.V32; begin end; procedure TFB.V33; begin end;
procedure TFB.V34; begin end; procedure TFB.V35; begin end; procedure TFB.V36; begin end; procedure TFB.V37; begin end;
procedure TFB.V38; begin end; procedure TFB.V39; begin end; procedure TFB.V40; begin end; procedure TFB.V41; begin end;
procedure TFB.V42; begin end; procedure TFB.V43; begin end; procedure TFB.V44; begin end; procedure TFB.V45; begin end;
procedure TFB.V46; begin end; procedure TFB.V47; begin end; procedure TFB.V48; begin end;
procedure TFB.V49; begin end;
function TFB.V50: Boolean; begin Result := False; end;
procedure TFB.V51; begin end; procedure TFB.V52; begin end; procedure TFB.V53; begin end; procedure TFB.V54; begin end;
procedure TFB.V55; begin end; procedure TFB.V56; begin end; procedure TFB.V57; begin end; procedure TFB.V58; begin end;
function TFB.V59: Integer; begin Result := 0; end;
procedure TFB.dep_00478FCC; begin end;
procedure TFB.dep_00479174; begin end;
procedure TFB.dep_0048BD94; begin end;
procedure TFB.dep_00475C58(B: Boolean); begin end;
procedure TF.dep_008C8A78(A, B: Single); begin end;
procedure TF.dep_008C8AB8(A, B: Single); begin end;
function TX.dep_008C3B18(P: TObject): TX; begin Result := nil; end;
function TX.dep_008C3AB8(P: TObject): TX; begin Result := nil; end;
procedure TX.dep_008C3C0C; begin end;
procedure TX.dep_008C3CD4; begin end;
procedure TX.dep_008C3A10; begin end;
function dep_008C39D0: TF; begin Result := nil; end;
procedure TV008C17C4.sub_008C17C4(X: TX);
begin
  if X <> nil then begin
    if F324.V50 then begin
      X := X.dep_008C3B18(F330);
      if F320.V50 then X.dep_008C3C0C else X.dep_008C3CD4;
    end else
      X := X.dep_008C3AB8(F330);
    X.dep_008C3A10;
    dep_008C39D0.dep_008C8A78(0, 0);
    dep_008C39D0.dep_008C8AB8(0, 0);
    if F320.V50 then begin
      dep_00478FCC;
      if (3 in dep_008C39D0.F2F4) or (dep_008C39D0 = dep_00900034.F44) then begin
        dep_008C39D0.dep_0048BD94;
        dep_008C39D0.V49;
        dep_008C39D0.dep_00479174;
      end else begin
        if dep_008C39D0.F57 then dep_008C39D0.dep_00475C58(False);
        if not dep_008C39D0.V20 then dep_008C39D0.V25(True);
        dep_008C39D0.V59;
      end;
      dep_00479174;
    end else
      dep_008C39D0.dep_00479174;
  end;
end;
end.
