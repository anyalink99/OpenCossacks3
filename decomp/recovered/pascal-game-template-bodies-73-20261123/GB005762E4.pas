unit GB005762E4;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TK = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TVec4;
end;
TN = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18, F1C, F20, F24: TK;
end;
TM = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TN;
  function dep_004EF108: TN;
end;
TQ = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TM;
  procedure dep_004F00DC(P: TObject);
end;
TB = class(TObject)
  function dep_004F0BE4(I: Integer): TQ;
end;
TA = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TB;
end;
TR = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC, F10: Single;
end;
TV = class(TObject)
  F4: TA;
  Pad0: array[0..$18-9] of Byte;
  F18: TR;
  F1C: TQ;
  F20, F30, F40, F50, F60, F70, F80, F90: TVec4;
  FA0: Boolean;
  FA4: Single;
  procedure sub_005762E4(P: TObject);
end;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4;
procedure dep_004AFC6C(X: Integer); stdcall;
implementation
function TM.dep_004EF108: TN; begin Result := nil; end;
procedure TQ.dep_004F00DC(P: TObject); begin end;
function TB.dep_004F0BE4(I: Integer): TQ; begin Result := nil; end;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4; begin end;
procedure dep_004AFC6C(X: Integer); stdcall; begin end;
procedure TV.sub_005762E4(P: TObject);
var M: TM;
begin
  F18.FC := 0;
  F18.F10 := 0;
  F1C := F4.F34.dep_004F0BE4(0);
  if FA0 then begin
    M := F1C.F18;
    F20 := M.F18.F18.F18;
    F30 := M.F18.F1C.F18;
    F40 := M.F18.F24.F18;
    F50 := M.F18.F20.F18;
    F60 := M.dep_004EF108.F18.F18;
    F70 := M.dep_004EF108.F1C.F18;
    F80 := M.dep_004EF108.F24.F18;
    F90 := M.dep_004EF108.F20.F18;
    M.F18.F18.F18 := dep_004A2DB0(F60, F20, FA4);
    M.F18.F1C.F18 := dep_004A2DB0(F70, F30, FA4);
    M.F18.F24.F18 := dep_004A2DB0(F80, F40, FA4);
    M.F18.F20.F18 := dep_004A2DB0(F90, F50, FA4);
    M.dep_004EF108.F18.F18 := M.F18.F18.F18;
    M.dep_004EF108.F1C.F18 := M.F18.F1C.F18;
    M.dep_004EF108.F24.F18 := M.F18.F24.F18;
    M.dep_004EF108.F20.F18 := M.F18.F20.F18;
  end;
  F1C.dep_004F00DC(P);
  dep_004AFC6C(4);
end;

end.
