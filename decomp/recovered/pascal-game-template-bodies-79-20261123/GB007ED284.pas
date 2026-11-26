unit GB007ED284;
//META {"keep_classes": ["TC007EBAE4"]}
interface
type
TPA = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(S: TObject); virtual;
end;
TQ = class(TObject)
  procedure dep_00858E88(S: TQ);
end;
TC007EBAE4 = class(TObject)
  Pad9: array[0..7] of Byte;
  FC, F10, F14, F18, F1C, F20: Integer;
  F24: TPA;
  F28: Integer;
  Pad0: array[0..3] of Byte;
  Pad1: array[0..3] of Byte;
  F34: Byte;
  F38: TPA;
  F3C, F40: Integer;
  F44: TQ;
  procedure dep_007ED714(A: Integer);
  procedure dep_007ED6C8(A: Integer);
  procedure dep_007ED6E4(A: Integer);
  procedure dep_007ED6F4(A: Integer);
  procedure dep_007ED7B0(A: Integer);
  procedure dep_007ED704(A: Byte);
  procedure dep_007ED858;
  procedure dep_007ED83C;
  procedure dep_004C43E0(S: TObject);
  procedure sub_007ED284(Source: TObject);
end;
implementation
procedure TPA.V0; begin end;
procedure TPA.V1; begin end;
procedure TPA.Assign(S: TObject); begin end;
procedure TQ.dep_00858E88(S: TQ); begin end;
procedure TC007EBAE4.dep_007ED714(A: Integer); begin end;
procedure TC007EBAE4.dep_007ED6C8(A: Integer); begin end;
procedure TC007EBAE4.dep_007ED6E4(A: Integer); begin end;
procedure TC007EBAE4.dep_007ED6F4(A: Integer); begin end;
procedure TC007EBAE4.dep_007ED7B0(A: Integer); begin end;
procedure TC007EBAE4.dep_007ED704(A: Byte); begin end;
procedure TC007EBAE4.dep_007ED858; begin end;
procedure TC007EBAE4.dep_007ED83C; begin end;
procedure TC007EBAE4.dep_004C43E0(S: TObject); begin end;
procedure TC007EBAE4.sub_007ED284(Source: TObject);
var S: TC007EBAE4;
begin
  Source := Source;
  Source := Source;
  Source := Source;
  if Source is TC007EBAE4 then begin
    S := TC007EBAE4(Source);
    dep_007ED714(S.F28);
    F24.Assign(S.F24);
    F10 := S.F10;
    F14 := S.F14;
    dep_007ED6C8(S.FC);
    dep_007ED6E4(S.F18);
    dep_007ED6F4(S.F1C);
    dep_007ED7B0(S.F20);
    dep_007ED704(S.F34);
    F3C := S.F3C;
    F40 := S.F40;
    F38.Assign(S.F38);
    dep_007ED858;
    if S.F44 <> nil then begin
      dep_007ED83C;
      F44.dep_00858E88(S.F44);
    end;
  end;
  dep_004C43E0(Source);
end;
end.
