unit GB00886CF0;
interface
uses GC00886CF0;
type
TV4 = array[0..3] of Single;
TMatrix = array[0..3] of TV4;
TFP = record P: TV4; S: TV4; F20, F24, F28: Single; end;
PFP = ^TFP;
TFPArr = array[0..0] of TFP;
PFPArr = ^TFPArr;
TD004AA724 = class(TObject)
  constructor dep_004AA724;
  procedure dep_004AA7AC(S: Single);
end;
TD00404544 = class(TObject)
  constructor dep_00404544;
  procedure dep_00424BA4(P: Pointer);
  function dep_00424D50(I: Integer): Pointer;
end;
TF68 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TV4;
end;
TF6C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TV4;
end;
TD004AA724C = class of TD004AA724;
TD00404544C = class of TD00404544;
TMO = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TMatrix;
end;
TObj = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TMO;
end;
TOw = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TObj;
end;
TMan = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: PFPArr;
  Pad1: array[0..$48-$38-1] of Byte;
  F48: Integer;
  Pad2: array[0..$50-$4C-1] of Byte;
  F50: Single;
  Pad3: array[0..$5C-$54-1] of Byte;
  F5C: Single;
  Pad4: array[0..$64-$60-1] of Byte;
  F64: Integer;
  F68: TF68;
  F6C: TF6C;
  F70: Single;
  Pad5: array[0..$79-$74-1] of Byte;
  F79: Boolean;
  F7A: Boolean;
  F7B: Boolean;
  Pad6: array[0..$88-$7C-1] of Byte;
  F88: Double;
  procedure dep_00885CB0(O: TOw; D: Double; A, B, C: Single);
  procedure dep_00885EF0(const V: TV4; var M: TMatrix);
end;
TSt = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  F8C: set of 0..31;
  Pad1: array[0..$114-$90-1] of Byte;
  F114: Boolean;
  F115: Boolean;
  Pad2: array[0..$131-$116-1] of Byte;
  F131: Byte;
  F132: Byte;
  F133: Byte;
  procedure dep_0088F148(S: Byte);
  procedure dep_0088EFE8(S: Byte);
  procedure dep_0088FB78(A: Byte; B: Byte);
  procedure dep_0088F0F0(S: Byte);
  procedure dep_0088FB14(S: Byte);
  procedure dep_0088FAF8(B: Boolean);
  procedure dep_0088F0E0(S: Byte; B: Boolean);
end;
TRCI = record
  Pad0: array[0..$18-1] of Byte;
  F18: TV4;
  Pad1: array[0..$64-$28-1] of Byte;
  F64: TSt;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TMan;
  Pad1: array[0..$17-$14-1] of Byte;
  F17: Boolean;
  F18: Boolean;
  F19: Boolean;
  F1A: Boolean;
  F1B: Boolean;
  F1C: Byte;
  F1D: Byte;
  F1E: Boolean;
  Pad2: Byte;
  F20: TV4;
  function dep_004CC5D8: Boolean;
  function dep_004CC5C8: TOw;
  function dep_004CCB68: Single;
  procedure sub_00886CF0(P1: Integer; var Rci: TRCI);
end;
var
  dep_004A8E2C: TD004AA724C;
  dep_00422354: TD00404544C;
procedure dep_004AFBBC(PName: Cardinal; P: Pointer); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFCDC; stdcall;
procedure dep_004AFD54(P: Pointer); stdcall;
function dep_004AFD0C(N: Integer): Cardinal; stdcall;
procedure dep_004AFD84(L: Cardinal; M: Cardinal); stdcall;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFC7C(L: Cardinal); stdcall;
procedure dep_004AFCBC(L: Cardinal; N: Integer); stdcall;
function dep_004A6E64(X, A, B: Single): Single;
function dep_004A29E8(const A, B: TV4): Single;
procedure dep_004A917C(A, B: Integer; L1: TD004AA724; L2: TD00404544);
procedure dep_004A229C(var D: TV4; const S: TV4);
procedure dep_004A21A0(var D: TV3; const S: TV4);
implementation
procedure dep_004AFBBC(PName: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFCDC; stdcall; begin end;
procedure dep_004AFD54(P: Pointer); stdcall; begin end;
function dep_004AFD0C(N: Integer): Cardinal; stdcall; begin Result := 0; end;
procedure dep_004AFD84(L: Cardinal; M: Cardinal); stdcall; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFC7C(L: Cardinal); stdcall; begin end;
procedure dep_004AFCBC(L: Cardinal; N: Integer); stdcall; begin end;
function dep_004A6E64(X, A, B: Single): Single; begin Result := 0; end;
function dep_004A29E8(const A, B: TV4): Single; begin Result := 0; end;
procedure dep_004A917C(A, B: Integer; L1: TD004AA724; L2: TD00404544); begin end;
procedure dep_004A229C(var D: TV4; const S: TV4); begin end;
procedure dep_004A21A0(var D: TV3; const S: TV4); begin end;
constructor TD004AA724.dep_004AA724; begin end;
procedure TD004AA724.dep_004AA7AC(S: Single); begin end;
constructor TD00404544.dep_00404544; begin end;
procedure TD00404544.dep_00424BA4(P: Pointer); begin end;
function TD00404544.dep_00424D50(I: Integer): Pointer; begin Result := nil; end;
procedure TMan.dep_00885CB0(O: TOw; D: Double; A, B, C: Single); begin end;
procedure TMan.dep_00885EF0(const V: TV4; var M: TMatrix); begin end;
procedure TSt.dep_0088F148(S: Byte); begin end;
procedure TSt.dep_0088EFE8(S: Byte); begin end;
procedure TSt.dep_0088FB78(A: Byte; B: Byte); begin end;
procedure TSt.dep_0088F0F0(S: Byte); begin end;
procedure TSt.dep_0088FB14(S: Byte); begin end;
procedure TSt.dep_0088FAF8(B: Boolean); begin end;
procedure TSt.dep_0088F0E0(S: Byte; B: Boolean); begin end;
function TX.dep_004CC5D8: Boolean; begin Result := False; end;
function TX.dep_004CC5C8: TOw; begin Result := nil; end;
function TX.dep_004CCB68: Single; begin Result := 0; end;
procedure TX.sub_00886CF0(P1: Integer; var Rci: TRCI);
var
  N: Integer;
  DistList: TD004AA724;
  ObjList: record L: TD00404544; end;
  ListIdx: Cardinal;
  InnerColor: TV4;
  LastTr: TV3;
  Mat: TMatrix;
  I: Integer;
  FP: PFP;
  Q: TMan;
begin
  if (F10 <> nil) and dep_004CC5D8 then
  begin
    with F10 do
      if not F79 and (F5C > 0) then
      begin
        Q := Self.F10;
        Q := Q;
        Q := Q;
        dep_00885CB0(Self.dep_004CC5C8, (Abs(Q.F70) + 1) * Q.F88, Q.F5C, Q.F48, dep_004A6E64(Self.dep_004CCB68, 0, 1) * Q.F50);
      end;
    F17 := 4 in Rci.F64.F8C;
    F18 := 8 in Rci.F64.F8C;
    F19 := 2 in Rci.F64.F8C;
    F1C := Rci.F64.F131;
    F1D := Rci.F64.F133;
    F1A := 20 in Rci.F64.F8C;
    F1E := Rci.F64.F115;
    F1B := Rci.F64.F114;
    dep_004AFBBC($B00, @F20);
    dep_004AFDCC;
    dep_004AFD54(@dep_004CC5C8.F5C.F50.F68);
    Rci.F64.dep_0088F148(4);
    Rci.F64.dep_0088EFE8($14);
    Rci.F64.dep_0088F148(8);
    Rci.F64.dep_0088FB78(6, 1);
    Rci.F64.dep_0088F0F0(2);
    Rci.F64.dep_0088FB14(3);
    if F10.F7B then
      Rci.F64.dep_0088FAF8(False);
    N := F10.F64;
    if N > 1 then
    begin
      DistList := dep_004A8E2C.dep_004AA724;
      ObjList.L := dep_00422354.dep_00404544;
      for I := 0 to N - 1 do
      begin
        FP := @F10.F34^[I];
        DistList.dep_004AA7AC(dep_004A29E8(Rci.F18, FP^.P));
        ObjList.L.dep_00424BA4(FP);
      end;
      dep_004A917C(0, N - 1, DistList, ObjList.L);
      dep_004AFBBC($BA6, @Mat);
      ListIdx := dep_004AFD0C(1);
      try
        dep_004AFD84(ListIdx, $1300);
        F10.dep_00885EF0(F10.F6C.F18, Mat);
        dep_004AFCDC;
        dep_004AFDCC;
        LastTr := dep_008F4A98;
        dep_004A229C(InnerColor, F10.F68.F18);
        for I := N - 1 downto 0 do
        begin
          FP := ObjList.L.dep_00424D50(I);
          dep_004AFE74(FP^.P[0] - LastTr[0], FP^.P[1] - LastTr[1], FP^.P[2] - LastTr[2]);
          dep_004A21A0(LastTr, FP^.P);
          InnerColor[3] := (FP^.F20 * FP^.F24) / Sqr(FP^.F28);
          dep_004AFCA4(@InnerColor);
          dep_004AFC7C(ListIdx);
        end;
        dep_004AFDBC;
      finally
        dep_004AFCBC(ListIdx, 1);
      end;
      ObjList.L.Free;
      DistList.Free;
    end;
    dep_004AFDBC;
    dep_004AFCA4(@F20);
    if F10.F7B then
      Rci.F64.dep_0088FAF8(F1B);
    Rci.F64.dep_0088FB14(Byte(F1E));
    Rci.F64.dep_0088F0E0(2, F19);
    Rci.F64.dep_0088FB78(F1C, F1D);
    Rci.F64.dep_0088F0E0(8, F18);
    Rci.F64.dep_0088F0E0($14, F1A);
    Rci.F64.dep_0088F0E0(4, F17);
  end;
end;
end.
