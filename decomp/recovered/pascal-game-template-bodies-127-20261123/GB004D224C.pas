unit GB004D224C;
interface
{$G+}
uses GC004D224C;
type
TR = record Left, Top, Right, Bottom: Integer; end;
T24 = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  function V18: Integer; virtual; abstract;
  function V1C: Integer; virtual; abstract;
end;
TP1 = class(TObject) Pd: array[0..$24-5] of Byte; F24: T24; end;
TX = class;
T5C = class(TObject)
  procedure dep_004CFDCC(X: TX);
  procedure dep_004D02B4(P1: TP1; P2: Integer; X: TX; A, B: Integer; C: Byte; D: Integer);
end;
T13C = class(TObject) Pd: array[0..$5C-5] of Byte; F5C: T5C;
  procedure dep_004CA154; end;
T20 = class(TObject) procedure dep_004C0464;
  procedure dep_004C04C8; end;
TX = class(TObject)
  Pd: array[0..$1C-5] of Byte; F1C: Boolean; Pd1: array[0..2] of Byte; F20: T20;
  Pd2: array[0..$100-$24-1] of Byte; F100: TR; F110: array[0..5] of Integer;
  F128: Integer; Pd3: array[0..$13C-$12C-1] of Byte; F13C: T13C; F140: Integer; F144: Single; F148: Int64; F150: Single;
  Pd4: array[0..$1A0-$154-1] of Byte; F1A0: Byte;
  procedure dep_004D13D4;
  procedure sub_004D224C(P1: TP1; P2: Integer; D: Integer);
end;
type PI64 = ^Int64;
var dep_00902E8C: Integer; dep_00902E90: Integer;
var Freq: Int64 absolute dep_00902E8C;
procedure dep_00891630(var T: Int64);
procedure dep_004B03B8;
procedure dep_004B0304;
procedure dep_004AFB94; stdcall;
procedure dep_004AFC5C(A, B, C, D: Integer); stdcall;
implementation
procedure dep_00891630(var T: Int64); begin end;
procedure dep_004B03B8; begin end;
procedure dep_004B0304; begin end;
procedure dep_004AFB94; stdcall; begin end;
procedure dep_004AFC5C(A, B, C, D: Integer); stdcall; begin end;
procedure T5C.dep_004CFDCC(X: TX); begin end;
procedure T5C.dep_004D02B4(P1: TP1; P2: Integer; X: TX; A, B: Integer; C: Byte; D: Integer); begin end;
procedure T13C.dep_004CA154; begin end;
procedure T20.dep_004C0464; begin end;
procedure T20.dep_004C04C8; begin end;
procedure TX.dep_004D13D4; begin end;
procedure TX.sub_004D224C(P1: TP1; P2: Integer; D: Integer);
var T1, T0: Int64; R, S: TR;
begin
  if dep_00901B8D and not F1C and (F20 <> nil) and (F13C <> nil) and (F13C.F5C <> nil) then
  begin
    dep_00891630(T0);
    F13C.dep_004CA154;
    F13C.F5C.dep_004CFDCC(Self);
    F1C := True;
    try
      F20.dep_004C0464;
      try
        if F140 = 0 then dep_00891630(F148);
        F128 := $60;
        dep_004B03B8;
        dep_004D13D4;
        R.Left := 0;
        R.Top := 0;
        R.Right := P1.F24.V1C;
        R.Bottom := P1.F24.V18;
        dep_004AFC5C(R.Left, R.Top, R.Right, R.Bottom);
        S := F100;
        F100 := R;
        F13C.F5C.dep_004D02B4(P1, P2, Self, F100.Right, F100.Bottom, F1A0, D);
        F100 := S;
        with F100 do dep_004AFC5C(Left, Top, Right, Bottom);
        dep_004B0304;
        dep_004AFB94;
        Inc(F140);
        dep_00891630(T1);
        F150 := (T1 - T0) / Freq;
        Dec(T1, F148);
        if T1 > 0 then F144 := (F140 * Freq) / T1;
        dep_004B0304;
      finally
        F20.dep_004C04C8;
      end;
    finally
      F1C := False;
    end;
  end;
end;
initialization
  dep_00902E90 := 0;
end.
