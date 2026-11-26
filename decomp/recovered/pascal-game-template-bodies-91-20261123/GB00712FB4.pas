unit GB00712FB4;
//SYM TX.sub_00712FB4
interface
type
TG = class(TObject)
  procedure dep_00576F6C(V: Integer);
  function dep_00576F90: Integer;
  procedure dep_00576E08(B: Byte);
end;
TH = class(TObject) Pad: array[4..$4F] of Byte; F50: TG; end;
TK = class(TObject) Pad: array[4..$17] of Byte; F18: TG; procedure dep_00739268(V: Integer); end;
TX = class(TObject)
  Pad: array[4..$4F] of Byte; F50: TH; Pad2: array[$54..$5B] of Byte; F5C: TK;
  Pad3: array[$60..$F0] of Byte; FF1: Boolean; Pad4: Word;
  FF4, FF8, FFC, F100, F104, F108, F10C: Integer; F110, F114: Single; F118: Integer; F11C: Byte; Pad5: array[$11D..$11F] of Byte;
  F120, F124, F128, F12C, F130, F134, F138, F13C, F140, F144, F148: Integer; F14C: Byte; Pad6: array[$14D..$14F] of Byte; F150: Integer;
  procedure dep_007130A0(A, B, C, D, E, F: Integer; S1, S2: Single; G: TG;
    I1, I2, I3, I4, I5, I6, I7, I8, I9, I10, I11: Integer; Bt: Byte; I12, P: Integer);
  procedure sub_00712FB4(P: Integer);
end;
implementation
procedure TG.dep_00576F6C(V: Integer); begin end;
function TG.dep_00576F90: Integer; begin Result := 0; end;
procedure TG.dep_00576E08(B: Byte); begin end;
procedure TK.dep_00739268(V: Integer); begin end;
procedure TX.dep_007130A0(A, B, C, D, E, F: Integer; S1, S2: Single; G: TG;
    I1, I2, I3, I4, I5, I6, I7, I8, I9, I10, I11: Integer; Bt: Byte; I12, P: Integer); begin end;
procedure TX.sub_00712FB4(P: Integer);
begin
  P := P;   P := P;   P := P;   P := P;   P := P;   P := P;   P := P;   P := P;   P := P;   P := P; 
  if FF1 then
  begin
    F50.F50.dep_00576F6C(F118);
    F5C.dep_00739268(F50.F50.dep_00576F90);
    F5C.F18.dep_00576E08(F11C);
    dep_007130A0(FF4, FF8, FFC, F100, F104, F108, F114, F110, F5C.F18,
      F120, F124, F128, F12C, F130, F134, F138, F13C, F140, F144, F148, F14C, F150, P);
  end;
end;
end.
