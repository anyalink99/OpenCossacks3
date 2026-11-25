unit GB007C4798;
interface
type
TS = set of 0..7;
TR = record A, B: Integer; T: Double; end;
TVec3 = record X, Y, Z: Single; end;
TW90 = class(TObject)
  procedure dep_0085A694(O: TObject);
end;
TW88 = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: TW90;
end;
TW64 = class(TObject)
  Pad0: array[0..$108-5] of Byte;
  F108: TS;
  function dep_0088F1A0: TW88;
end;
TP = ^TPR;
TPR = record
  F0: Integer;
  F4: Integer;
  F8: TVec3;
  Pad0: array[0..$64-$14-1] of Byte;
  F64: TW64;
end;
TW68 = class(TObject)
  procedure dep_0050B6D4(var R: TR);
end;
TW5C = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TObject;
  Pad1: array[0..$68-$54-1] of Byte;
  F68: TW68;
end;
TWC = class(TObject)
  procedure dep_004CCD2C(O: TObject; const P: TPR);
  procedure dep_004CCD80(O: TObject; const P: TPR);
end;
TWA4 = class(TObject)
  procedure dep_00569104(P: TP; S: Single);
end;
TV007C4798 = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TW5C;
  Pad1: array[0..$A0-$60-1] of Byte;
  FA0: Boolean;
  Pad2: array[0..$A4-$A1-1] of Byte;
  FA4: TWA4;
  Pad3: array[0..$148-$A8-1] of Byte;
  F148: Double;
  Pad4: array[0..$194-$150-1] of Byte;
  F194: TObject;
  procedure dep_004CBB74(var R: TR);
  procedure dep_007CBFE4;
  function dep_004CA154: Pointer;
  function dep_004CC458: Boolean;
  function dep_004CC430: TWC;
  function dep_004CA480: Pointer;
  procedure sub_007C4798(P: TP);
end;
procedure dep_004AFDCC;
procedure dep_004AFD7C(M: Pointer); stdcall;
procedure dep_004AFDBC;
function dep_004A396C(const V: TVec3; M: Pointer): Single;
implementation
procedure TW90.dep_0085A694(O: TObject); begin end;
function TW64.dep_0088F1A0: TW88; begin Result := nil; end;
procedure TW68.dep_0050B6D4(var R: TR); begin end;
procedure TWC.dep_004CCD2C(O: TObject; const P: TPR); begin end;
procedure TWC.dep_004CCD80(O: TObject; const P: TPR); begin end;
procedure TWA4.dep_00569104(P: TP; S: Single); begin end;
procedure TV007C4798.dep_004CBB74(var R: TR); begin end;
procedure TV007C4798.dep_007CBFE4; begin end;
function TV007C4798.dep_004CA154: Pointer; begin Result := nil; end;
function TV007C4798.dep_004CC458: Boolean; begin Result := False; end;
function TV007C4798.dep_004CC430: TWC; begin Result := nil; end;
function TV007C4798.dep_004CA480: Pointer; begin Result := nil; end;
procedure dep_004AFDCC; begin end;
procedure dep_004AFD7C(M: Pointer); stdcall; begin end;
procedure dep_004AFDBC; begin end;
function dep_004A396C(const V: TVec3; M: Pointer): Single; begin Result := 0; end;
procedure TV007C4798.sub_007C4798(P: TP);
var R: TR;
begin
  if not FA0 then begin
    F5C.F68.dep_0050B6D4(R);
    if R.T > F148 then begin
      dep_004CBB74(R);
      F148 := R.T;
    end;
    dep_007CBFE4;
  end;
  dep_004AFDCC;
  dep_004AFD7C(dep_004CA154);
  if (F194 <> nil) and (3 in P.F64.F108) then
    P.F64.dep_0088F1A0.F90.dep_0085A694(F194);
  if dep_004CC458 then begin
    dep_004CC430.dep_004CCD2C(F5C.F50, P^);
    FA4.dep_00569104(P, dep_004A396C(P.F8, dep_004CA480));
    dep_004CC430.dep_004CCD80(F5C.F50, P^);
  end else
    FA4.dep_00569104(P, dep_004A396C(P.F8, dep_004CA480));
  dep_004AFDBC;
end;
end.
