unit GB00813FF0;
interface
{$G+}
uses GC00813FF0;
type
TGL = class;
TVec3 = record X, Y, Z: Single; end;
TPt = record X, Y: Integer; end;
TP = packed record Pad0: array[0..$64-$0-1] of Byte; F64: TGL; Pad1: array[0..$E0-$68-1] of Byte; FE0: TVec3; end;
TSet8 = set of 0..7;
TR44 = record A: array[0..15] of Integer; end;
TRCC = record A: array[0..11] of Integer; end;
TM1 = procedure of object;
TM2 = procedure of object;
TX = class;
T190 = class(TObject) Pad0: array[0..$81-$4-1] of Byte; F81: Byte; Pad1: array[0..$84-$82-1] of Byte; F84: Integer;
  function dep_0085ABF8: Integer;
  procedure dep_0085AB7C(B: Byte); end;
TGL = class(TObject) Pad0: array[0..$8C-$4-1] of Byte; F8C: TSet8; F8D: TSet8; Pad1: array[0..$B0-$8E-1] of Byte; FB0: Cardinal; FB4: Cardinal; Pad2: array[0..$115-$B8-1] of Byte; F115: Byte; Pad3: array[0..$134-$116-1] of Byte; F134: Single; Pad4: array[0..$150-$138-1] of Byte; F150: Integer; F154: Integer;
  procedure dep_0088EFE8(B: Byte);
  procedure dep_0088F35C(A, B: Integer);
  procedure dep_0088EF90(B: Byte);
  procedure dep_0088FC8C(A, B: Integer);
  procedure dep_0088F7BC;
  procedure dep_0088FB14(B: Byte);
  procedure dep_0088FBC0(S: Single);
  procedure dep_0088F0E0(A: Byte; B: Boolean);
  procedure dep_0088F244(A: T190; const B: TP);
  procedure dep_0088F1B8(A: T190; const B: TP; C: TX); end;
TCell = class;
TList89 = class(TObject) Pad0: array[0..$C-$4-1] of Byte; FC: Integer;
  function dep_0089DF30(I: Integer): TCell;
  procedure dep_0089DD90(O: TObject);
  function dep_0081A8E4: Cardinal; end;
T12C = class(TObject) Pad0: array[0..$34-$4-1] of Byte; F34: TList89; F38: TList89; Pad1: array[0..$40-$3C-1] of Byte; F40: TM2; F48: TM1;
  procedure dep_0081ADF8(A: Integer; B, C: Single);
  procedure dep_0081AE94(I: Integer; A, B: Single);
  procedure dep_0081AEAC(I: Integer; A, B: Single);
  function dep_0081AC70(I: Integer): Boolean; end;
TO8b = class(TObject) Pad0: array[0..$8-$4-1] of Byte; F8: Integer; end;
TO8 = class(TObject) F4: Integer; F8: TO8b; end;
TCell = class(TObject) Pad0: array[0..$24-$4-1] of Byte; F24: Boolean; Pad1: array[0..$28-$25-1] of Byte; F28: Integer; F2C: Integer;
  procedure dep_00818920(A: T12C; B: Byte);
  function dep_0081A85C: Integer;
  procedure dep_00819E58(A: T12C);
  function dep_0081881C: Integer;
  function dep_00818808(K: Integer): TO8; end;
T16C = class(TObject) procedure dep_004EF810(const P: TP);
  procedure dep_004EFAFC(const P: TP); end;
TFA0 = class(TObject) F4: Integer; F8: Integer; end;
T40 = class(TObject) procedure dep_004F00DC(const P: TP);
  procedure dep_004F0304(const P: TP; var R: TR44);
  procedure dep_004F025C(const P: TP);
  procedure dep_004F047C(const P: TP); end;
TL4F = class(TObject) function dep_004F0BE4(I: Integer): T40; end;
TFAC = class(TObject) Pad0: array[0..$34-$4-1] of Byte; F34: TL4F; end;
TF18 = class(TObject) Pad0: array[0..$44-$4-1] of Byte; F44: TR44; F84: Boolean; end;
TFA8 = class(TObject) Pad0: array[0..$18-$4-1] of Byte; F18: TF18; end;
T178 = class(TObject) Pad0: array[0..$190-$4-1] of Byte; F190: T190; end;
TX = class(TObject) Pad0: array[0..$A0-$4-1] of Byte; FA0: TFA0; Pad1: array[0..$A8-$A4-1] of Byte; FA8: TFA8; FAC: TFAC; FB0: TM2; FB8: TM1; FC0: TM1; Pad2: array[0..$C9-$C8-1] of Byte; FC9: Byte; FCA: TSet8; Pad3: array[0..$CC-$CB-1] of Byte; FCC: TRCC; FFC: TRCC; F12C: T12C; F130: array of array of TCell; Pad4: array[0..$13C-$134-1] of Byte; F13C: Integer; Pad5: array[0..$148-$140-1] of Byte; F148: TSet8; F149: TSet8; Pad6: array[0..$14C-$14A-1] of Byte; F14C: Integer; F150: Byte; Pad7: array[0..$154-$151-1] of Byte; F154: Single; F158: Single; Pad8: array[0..$168-$15C-1] of Byte; F168: Byte; Pad9: array[0..$16C-$169-1] of Byte; F16C: T16C; Pad9b: array[0..$178-$170-1] of Byte; F178: T178; Pad10: array[0..$18C-$17C-1] of Byte; F18C: TVec3; F198: TVec3;
  procedure dep_008185C0;
  procedure dep_00818554;
  procedure dep_00812E34;
  procedure dep_0081805C;
  function dep_0081827C(S: Single): Integer;
  function dep_008182CC(S: Single): Integer;
  function dep_008181F4(I: Integer): Single;
  function dep_00818238(I: Integer): Single;
  procedure sub_00813FF0(const P: TP);
end;
procedure dep_00828E3C(var A: TRCC; var B, C: TVec3);
procedure dep_004AFC4C(A, B, C: Integer); stdcall;
procedure dep_004AFBBC(A: Integer; P: Pointer); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFC7C(A: Cardinal); stdcall;
var dep_008FA690: array[0..255] of Integer;
function dep_004A582C(const A, B: TVec3): Single;
implementation
procedure dep_00828E3C(var A: TRCC; var B, C: TVec3); begin end;
procedure dep_004AFC4C(A, B, C: Integer); stdcall; begin end;
procedure dep_004AFBBC(A: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFC7C(A: Cardinal); stdcall; begin end;
function T190.dep_0085ABF8: Integer; begin Result := 0; end;
procedure T190.dep_0085AB7C(B: Byte); begin end;
procedure TGL.dep_0088EFE8(B: Byte); begin end;
procedure TGL.dep_0088F35C(A, B: Integer); begin end;
procedure TGL.dep_0088EF90(B: Byte); begin end;
procedure TGL.dep_0088FC8C(A, B: Integer); begin end;
procedure TGL.dep_0088F7BC; begin end;
procedure TGL.dep_0088FB14(B: Byte); begin end;
procedure TGL.dep_0088FBC0(S: Single); begin end;
procedure TGL.dep_0088F0E0(A: Byte; B: Boolean); begin end;
procedure TGL.dep_0088F244(A: T190; const B: TP); begin end;
procedure TGL.dep_0088F1B8(A: T190; const B: TP; C: TX); begin end;
function TList89.dep_0089DF30(I: Integer): TCell; begin Result := nil; end;
procedure TList89.dep_0089DD90(O: TObject); begin end;
function TList89.dep_0081A8E4: Cardinal; begin Result := 0; end;
procedure T12C.dep_0081ADF8(A: Integer; B, C: Single); begin end;
procedure T12C.dep_0081AE94(I: Integer; A, B: Single); begin end;
procedure T12C.dep_0081AEAC(I: Integer; A, B: Single); begin end;
function T12C.dep_0081AC70(I: Integer): Boolean; begin Result := False; end;
procedure TCell.dep_00818920(A: T12C; B: Byte); begin end;
function TCell.dep_0081A85C: Integer; begin Result := 0; end;
procedure TCell.dep_00819E58(A: T12C); begin end;
procedure T16C.dep_004EF810(const P: TP); begin end;
procedure T16C.dep_004EFAFC(const P: TP); begin end;
function TX.dep_008181F4(I: Integer): Single; begin Result := 0; end;
function TX.dep_00818238(I: Integer): Single; begin Result := 0; end;
function dep_004A582C(const A, B: TVec3): Single; begin Result := 0; end;
function TCell.dep_0081881C: Integer; begin Result := 0; end;
function TCell.dep_00818808(K: Integer): TO8; begin Result := nil; end;
procedure T40.dep_004F00DC(const P: TP); begin end;
procedure T40.dep_004F0304(const P: TP; var R: TR44); begin end;
procedure T40.dep_004F025C(const P: TP); begin end;
procedure T40.dep_004F047C(const P: TP); begin end;
function TL4F.dep_004F0BE4(I: Integer): T40; begin Result := nil; end;
procedure TX.dep_008185C0; begin end;
procedure TX.dep_00818554; begin end;
procedure TX.dep_00812E34; begin end;
procedure TX.dep_0081805C; begin end;
function TX.dep_0081827C(S: Single): Integer; begin Result := 0; end;
function TX.dep_008182CC(S: Single): Integer; begin Result := 0; end;
procedure TX.sub_00813FF0(const P: TP);
var A0, A1, A2, A3: TPt; L24, L25: Boolean; L28, L2C: Cardinal; L30, L34: Integer; L38: Single;
  L44, L50, L5C, L68, L74: TVec3; I, J, K: Integer; Cell: TCell;
begin
  if (FA0 = nil) or (FA0.F4 = 0) or (FA0.F8 = 0) or (FAC = nil) then Exit;
  if Assigned(FB8) then F12C.F48 := FB8
  else if Assigned(FC0) then F12C.F48 := dep_008185C0
  else F12C.F48 := dep_00818554;
  if Assigned(FB0) then F12C.F40 := FB0
  else F12C.F40 := dep_00812E34;
  if 0 in F148 then dep_0081805C;
  dep_00828E3C(FFC, L44, L50);
  A0.X := dep_0081827C(L44.X);
  A0.Y := dep_008182CC(L44.Z);
  A1.X := dep_0081827C(L50.X);
  A1.Y := dep_008182CC(L50.Z);
  dep_00828E3C(FCC, L5C, L68);
  A2.X := dep_0081827C(L5C.X);
  A2.Y := dep_008182CC(L5C.Z);
  A3.X := dep_0081827C(L68.X);
  A3.Y := dep_008182CC(L68.Z);
  F12C.dep_0081ADF8(F13C, F154, F158);
  for I := A0.X to A1.X do begin
    F12C.dep_0081AE94(I, I * F13C - FA0.F4 div 2, (I + 1) * F13C - FA0.F4 div 2);
    for J := A0.Y to A1.Y do begin
      L74.X := dep_008181F4(I);
      K := I;
      K := I;
      L74.Y := 0;
      L74.Z := dep_00818238(J);
      L38 := Sqrt(Sqr(F13C) / 2);
      if (I >= A2.X) and (I <= A3.X) and (J >= A2.Y) and (J <= A3.Y) and (dep_004A582C(P.FE0, L74) > L38) then Continue;
      Cell := F130[I][J];
      if Cell.F24 then begin
        F12C.dep_0081AEAC(J, -(J + 1) * F13C + FA0.F8 div 2, -J * F13C + FA0.F8 div 2);
        Cell.dep_00818920(F12C, F168);
      end else if Cell.dep_0081A85C = 0 then begin
        F12C.dep_0081AEAC(J, -(J + 1) * F13C + FA0.F8 div 2, -J * F13C + FA0.F8 div 2);
        Cell.dep_00819E58(F12C);
      end;
      F12C.F38.dep_0089DD90(Cell);
      F14C := F14C + Cell.F2C;
    end;
  end;
  if (1 in F149) or (F150 <> 0) then begin
    if 1 in F149 then begin
      L25 := 4 in P.F64.F8C;
      L28 := P.F64.FB0;
      L2C := P.F64.FB4;
      P.F64.dep_0088EFE8(4);
      P.F64.dep_0088F35C($408, $1B02);
    end;
    if F150 <> 0 then begin
      L24 := 3 in P.F64.F8C;
      L30 := P.F64.F150;
      L34 := P.F64.F154;
      P.F64.dep_0088EF90(3);
      P.F64.dep_0088FC8C($408, dep_008FA690[F150]);
      P.F64.dep_0088F7BC;
    end;
  end;
  if (FC9 <> 2) and (F12C.F38.FC > 0) then begin
    F16C.dep_004EF810(P);
    for K := 0 to F12C.F38.FC - 1 do begin
      Cell := F12C.F38.dep_0089DF30(K);
      dep_004AFC7C(Cell.dep_0081A85C);
      Inc(dep_008F6200);
      Inc(dep_008F61FC, Cell.F2C);
    end;
    F16C.dep_004EFAFC(P);
  end;
  if (1 in F149) or (F150 <> 0) then begin
    if 1 in F149 then begin
      P.F64.dep_0088F0E0(4, L25);
      if L28 > 0 then P.F64.dep_0088F35C($404, L28);
      if L2C > 0 then P.F64.dep_0088F35C($405, L2C);
    end;
    if F150 <> 0 then begin
      P.F64.dep_0088F0E0(3, L24);
      P.F64.dep_0088FC8C(L30, L34);
    end;
  end;
end;

end.
