unit GB006FFCAC;
interface
type
  T129 = array[0..128] of Char;
  T8000 = array[0..7999] of Byte;
  T1025 = array[0..1024] of Char;
  T260 = array[0..259] of Char;
  T256 = array[0..255] of Char;
  TH = class
    procedure dep_007059F0(const A: array of Pointer);
  end;
  TC = class
    Pad0: array[0..$140-5] of Byte;
    F140: TH;
  end;
  TB = class
    Pad0: array[0..$24-5] of Byte;
    F24: TC;
  end;
  TG = class
    Pad0: array[0..$280-5] of Byte;
    F280: TB;
  end;
procedure sub_006FFCAC(P1: Integer; P2: Double; P3: Integer; P4: Integer; P5: T129; P6: T8000; P7: Double; P8: Double; P9: Double; P10: Integer; P11: Integer; P12: Integer; P13: Integer; P14: T1025; P15: Integer; P16: T260; P17: Integer; P18: Integer; P19: T256; P20: Integer; P21: Integer); cdecl;
implementation
var dep_0090512C: TG;
procedure TH.dep_007059F0(const A: array of Pointer); begin end;
procedure sub_006FFCAC(P1: Integer; P2: Double; P3: Integer; P4: Integer; P5: T129; P6: T8000; P7: Double; P8: Double; P9: Double; P10: Integer; P11: Integer; P12: Integer; P13: Integer; P14: T1025; P15: Integer; P16: T260; P17: Integer; P18: Integer; P19: T256; P20: Integer; P21: Integer); cdecl;
var A: array of Pointer;
begin
  if (dep_0090512C <> nil) and (dep_0090512C.F280.F24.F140 <> nil) then
  begin
    SetLength(A, 21);
    A[0] := @P1;
    A[1] := @P2;
    A[2] := @P3;
    A[3] := @P4;
    A[4] := @P5;
    A[5] := @P6;
    A[6] := @P7;
    A[7] := @P8;
    A[8] := @P9;
    A[9] := @P10;
    A[10] := @P11;
    A[11] := @P12;
    A[12] := @P13;
    A[13] := @P14;
    A[14] := @P15;
    A[15] := @P16;
    A[16] := @P17;
    A[17] := @P18;
    A[18] := @P19;
    A[19] := @P20;
    A[20] := @P21;
    dep_0090512C.F280.F24.F140.dep_007059F0(A);
    A := nil;
  end;
end;
end.
