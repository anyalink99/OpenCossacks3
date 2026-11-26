unit GB005D85C0;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TM = array[0..15] of Single;
TR96 = record M: TM; V: TVec4; U: TVec4; end;
TG = class(TObject)
  procedure dep_0088F148(B: Byte);
  procedure dep_0088F0F0(B: Byte);
  procedure dep_0088F7BC;
end;
TP = record
  Pad0: array[0..$60-1] of Byte;
  F60: Byte;
  Pad1: array[0..$64-$61-1] of Byte;
  F64: TG;
  Pad2: array[0..$90-$68-1] of Byte;
  F90: TR96;
  Pad3: array[0..$102-$F0-1] of Byte;
  F102: Boolean;
end;
TE = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$14-$10-1] of Byte;
  F14: Boolean;
  Pad2: array[0..$18-$15-1] of Byte;
  F18: Integer;
  F1C: Single;
  F20: Byte;
  F21: Boolean;
  Pad3: array[0..$24-$22-1] of Byte;
  F24: Integer;
  F28: Single;
  F2C: Integer;
  F30: Single;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(E: TE); virtual;
end;
TItem = class(TObject)
  procedure dep_005D8A10(var P: TP);
end;
TBase = class(TObject)
  function dep_00425DDC: Integer;
  procedure dep_004260DC(I: Integer);
end;
TL = class(TBase)
  function dep_005D70EC(I: Integer): TE;
  function dep_005D715C(I: Integer): Integer;
  function dep_005D7114(I: Integer): TE;
  function dep_005D7064: TE;
  procedure dep_005D71A0(var P: TP);
end;
TB8 = class(TBase)
  procedure dep_005D948C(var P: TP);
end;
TB4 = class(TBase)
  procedure dep_005D7AA8(var P: TP);
end;
TA0 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TItem;
end;
T58 = class(TObject)
  procedure dep_0081EAA8(var P: TP; var A, B: Byte; var C: Integer; var D, E: Byte);
  procedure dep_0081EBA4(var P: TP; A, B: Byte; C: Integer; D, E: Byte);
end;
TX = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Byte;
  Pad1: array[0..$58-$3D-1] of Byte;
  F58: T58;
  Pad2: array[0..$A0-$5C-1] of Byte;
  FA0: TA0;
  FA4: TL;
  FA8: TL;
  FAC: TL;
  Pad3: array[0..$B4-$B0-1] of Byte;
  FB4: TB4;
  FB8: TB8;
  Pad4: array[0..$FC-$BC-1] of Byte;
  FFC: TR96;
  procedure sub_005D85C0(var P: TP; X: Single);
end;
procedure dep_004AFBBC(N: Cardinal; Q: Pointer); stdcall;
function dep_004A405C(const A, B: TM): TM;
procedure dep_004A7D00(const A: TM; var R: TR96);
function dep_004A357C(const A: TVec4): TVec4;
implementation
procedure TG.dep_0088F148(B: Byte); begin end;
procedure TG.dep_0088F0F0(B: Byte); begin end;
procedure TG.dep_0088F7BC; begin end;
procedure TE.V0; begin end;
procedure TE.V1; begin end;
procedure TE.V2(E: TE); begin end;
procedure TItem.dep_005D8A10(var P: TP); begin end;
function TBase.dep_00425DDC: Integer; begin Result := 0; end;
procedure TBase.dep_004260DC(I: Integer); begin end;
function TL.dep_005D70EC(I: Integer): TE; begin Result := nil; end;
function TL.dep_005D715C(I: Integer): Integer; begin Result := 0; end;
function TL.dep_005D7114(I: Integer): TE; begin Result := nil; end;
function TL.dep_005D7064: TE; begin Result := nil; end;
procedure TL.dep_005D71A0(var P: TP); begin end;
procedure TB8.dep_005D948C(var P: TP); begin end;
procedure TB4.dep_005D7AA8(var P: TP); begin end;
function TA0.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
procedure T58.dep_0081EAA8(var P: TP; var A, B: Byte; var C: Integer; var D, E: Byte); begin end;
procedure T58.dep_0081EBA4(var P: TP; A, B: Byte; C: Integer; D, E: Byte); begin end;
procedure dep_004AFBBC(N: Cardinal; Q: Pointer); stdcall; begin end;
function dep_004A405C(const A, B: TM): TM; begin end;
procedure dep_004A7D00(const A: TM; var R: TR96); begin end;
function dep_004A357C(const A: TVec4): TVec4; begin end;
procedure TX.sub_005D85C0(var P: TP; X: Single);
var L: TE; B9, BA: Byte; C: Integer; B11, B12: Byte;
  M1, M2: TM; R: TR96;
  I: Integer; E: TE;
begin
  if P.F102 then Exit;
  if P.F60 = 2 then Exit;
  I := 0;
  while I < FA8.dep_00425DDC do begin
    E := FA8.dep_005D70EC(I); E := E;
    if FA4.dep_005D715C(E.FC) < 0 then begin
      if (E.F14 and (E.F18 < E.F30 * E.F1C)) or (E.F21 and (E.F24 < E.F30 * E.F28)) or
        (not E.F14 and not E.F21) then
        FA8.dep_004260DC(I)
      else
        Inc(I);
    end else
      Inc(I);
  end;
  for I := 0 to FA4.dep_00425DDC - 1 do begin
    L := FA4.dep_005D70EC(I);
    E := FA8.dep_005D7114(L.FC);
    if E <> nil then begin
      if (L.F21 <> E.F21) or (L.F14 <> E.F14) then E.V2(L);
    end else
      FA8.dep_005D7064.V2(FA4.dep_005D70EC(I));
  end;
  if (FB8.dep_00425DDC <= 0) and (FB4.dep_00425DDC <= 0) and (FA8.dep_00425DDC <= 0) and
    (FAC.dep_00425DDC <= 0) and (FA0.FC <= 0) then Exit;
  if P.F60 = 3 then begin
    dep_004AFBBC($BA7, @M1);
    dep_004AFBBC($BA6, @M2);
    dep_004A7D00(dep_004A405C(M2, M1), R);
    FFC := R;
    FFC.V := dep_004A357C(P.F90.U);
    FFC.V.W := -FFC.V.W;
  end else
    FFC := P.F90;
  F58.dep_0081EAA8(P, B9, BA, C, B11, B12);
  if (F3C and 4) <> 0 then P.F64.dep_0088F148(5);
  for I := FA0.FC - 1 downto 0 do
    FA0.dep_0089DF30(I).dep_005D8A10(P);
  FB8.dep_005D948C(P);
  FB4.dep_005D7AA8(P);
  FA8.dep_005D71A0(P);
  FAC.dep_005D71A0(P);
  if (F3C and 4) <> 0 then P.F64.dep_0088F0F0(5);
  P.F64.dep_0088F7BC;
  F58.dep_0081EBA4(P, B9, BA, C, B11, B12);
end;
end.
