unit GB00765F90;
interface
type
TS32 = set of 0..31;
TSt = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  F8C: TS32;
  Pad1: array[0..$131-$90-1] of Byte;
  F131: Byte;
  F132: Byte;
  F133: Byte;
  procedure dep_0088EFE8(B: Byte);
  procedure dep_0088FB78(A, B: Byte);
  procedure dep_0088F0E0(A: Byte; B: Boolean);
end;
TR = record
  Pad0: array[0..$64-1] of Byte;
  F64: TSt;
end;
TIt = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Byte;
  Pad1: array[0..$68-$1D-1] of Byte;
  F68: Pointer;
  F6C: Pointer;
end;
TLst = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TIt;
end;
TA8 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TLst;
end;
TV00765F90 = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TA8;
  procedure dep_00765E00(const R: TR; P: Pointer);
  procedure dep_004CBF58(const R: TR; B1, B2: Byte);
  procedure sub_00765F90(const R: TR; B1, B2: Byte);
end;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
implementation
procedure TSt.dep_0088EFE8(B: Byte); begin end;
procedure TSt.dep_0088FB78(A, B: Byte); begin end;
procedure TSt.dep_0088F0E0(A: Byte; B: Boolean); begin end;
function TLst.dep_0089DF30(I: Integer): TIt; begin Result := nil; end;
procedure TV00765F90.dep_00765E00(const R: TR; P: Pointer); begin end;
procedure TV00765F90.dep_004CBF58(const R: TR; B1, B2: Byte); begin end;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure TV00765F90.sub_00765F90(const R: TR; B1, B2: Byte);
var C131, C133: Byte; S4, S8, S20, S5, S2: Boolean; I: Integer; Col: array[0..3] of Single;
begin
  if FA8 <> nil then
  begin
    S4 := 4 in R.F64.F8C;
    S8 := 8 in R.F64.F8C;
    S20 := 20 in R.F64.F8C;
    S5 := 5 in R.F64.F8C;
    C131 := R.F64.F131;
    C133 := R.F64.F133;
    S2 := 2 in R.F64.F8C;
    dep_004AFBBC($B00, @Col);
    R.F64.dep_0088EFE8(4);
    R.F64.dep_0088EFE8(8);
    R.F64.dep_0088EFE8($14);
    R.F64.dep_0088EFE8(5);
    R.F64.dep_0088FB78(1, 1);
    R.F64.dep_0088EFE8(2);
    dep_004AFC9C(1, 0, 0, 1);
    for I := 0 to FA8.F30.FC - 1 do
      if FA8.F30.dep_0089DF30(I).F1C = 1 then
      begin
        dep_004AFC9C(1, 0, 0, 1);
        dep_00765E00(R, FA8.F30.dep_0089DF30(I).F68);
        dep_004AFC9C(0, 0, 1, 1);
        dep_00765E00(R, FA8.F30.dep_0089DF30(I).F6C);
      end;
    dep_004AFCA4(@Col);
    R.F64.dep_0088F0E0(2, S2);
    R.F64.dep_0088FB78(C131, C133);
    R.F64.dep_0088F0E0(5, S5);
    R.F64.dep_0088F0E0($14, S20);
    R.F64.dep_0088F0E0(8, S8);
    R.F64.dep_0088F0E0(4, S4);
  end;
  dep_004CBF58(R, B1, B2);
end;
end.
