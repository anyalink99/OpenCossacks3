unit GB00568920;
interface
type
TA = class(TObject)
  Pad0: array[0..$93] of Byte;
  F98: Integer;
  Pad1: array[0..$53] of Byte;
  FF0: Integer;
  FF4: Integer;
  Pad2: array[0..3] of Byte;
  FFC: Integer;
  F100: Integer;
  F104: Boolean;
  Pad3: array[0..2] of Byte;
  F108: Double;
  F110: Double;
  F118: Double;
  Pad4: array[0..3] of Byte;
  F124: Integer;
  Pad5: array[0..$33] of Byte;
  F15C: Integer;
  F160: Integer;
end;
TV00568920 = class(TObject)
  Pad0: array[0..$9B] of Byte;
  FA0: TA;
  FA4: Integer;
  FA8: Integer;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  FB8: Integer;
  FBC: Integer;
  Pad1: array[0..$F] of Byte;
  FD0: Boolean;
  Pad2: array[0..$5A] of Byte;
  F12C: Integer;
  F130: Integer;
  F134: Integer;
  procedure dep_00569EB0;
  procedure dep_00569C98;
  procedure sub_00568920;
end;
implementation
procedure TV00568920.dep_00569EB0; begin end;
procedure TV00568920.dep_00569C98; begin end;
procedure TV00568920.sub_00568920;
var P: TA;
begin
  P := FA0;
  P.F98 := 0;
  FA4 := P.F15C;
  FA8 := P.F160;
  FB4 := P.FF0;
  FB8 := P.FF4;
  FBC := P.F124;
  if not P.F104 then begin
    FBC := -1;
    if F12C <> -1 then begin
      FB4 := F134;
      FAC := F130;
      FB0 := F134;
      F12C := -1;
    end;
    FD0 := False;
  end;
  P.F108 := 0;
  P.F110 := 0;
  P.F118 := 0;
  P.FFC := P.F100;
  if (F12C <> -1) and (FBC = -1) then begin
    if (FAC <> F130) or (F134 <> FB0) or (FAC > FB4) or (FB4 > FB0) then begin
      dep_00569EB0;
      FB4 := F12C;
      FAC := F130;
      FB0 := F134;
      dep_00569C98;
    end;
    F12C := -1;
  end;
end;
end.
