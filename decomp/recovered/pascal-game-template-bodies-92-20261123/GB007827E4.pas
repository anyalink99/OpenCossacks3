// symbol=GB007827E4.sub_007827E4 keep=@Outer keep_classes=TC004BF33C
unit GB007827E4;
interface
type
  TS8 = set of 0..7;
  TC004BF33C = class(TObject)
    F4: Integer;
    F8: Integer;
    constructor dep_004C05A4;
    procedure dep_004C06C0;
    procedure dep_004C0710;
  end;
  TQ = class(TObject)
    procedure V0; virtual;
    procedure V1; virtual;
    procedure V2; virtual;
    procedure V3; virtual;
    procedure V4; virtual;
    procedure V5; virtual;
    procedure V6; virtual;
    procedure V7; virtual;
    procedure V8; virtual;
    procedure V9; virtual;
    procedure V10; virtual;
    procedure V11; virtual;
    procedure V12; virtual;
    procedure V13; virtual;
    procedure V14; virtual;
    procedure V15; virtual;
    procedure V16; virtual;
    procedure V17; virtual;
    procedure V18; virtual;
    procedure V19; virtual;
    procedure V20; virtual;
    procedure V21; virtual;
    procedure V22; virtual;
    procedure V23; virtual;
    procedure V24; virtual;
    procedure V25; virtual;
    procedure V26; virtual;
    procedure V27; virtual;
    procedure V28; virtual;
    procedure V29; virtual;
    procedure V30; virtual;
    procedure V31; virtual;
    procedure V32; virtual;
    procedure V33; virtual;
    procedure V34; virtual;
    procedure V35; virtual;
    procedure V36(X: Integer); virtual;
  end;
  TObj = class(TObject)
    Pad0: array[0..$120-4-1] of Byte;
    F120: Boolean;
  end;
procedure dep_004AFD84(A, B: Integer); stdcall;
procedure dep_004AFCDC; stdcall;
procedure dep_004AFC7C(A: Integer); stdcall;
procedure Outer;
implementation
constructor TC004BF33C.dep_004C05A4; begin end;
procedure TC004BF33C.dep_004C06C0; begin end;
procedure TC004BF33C.dep_004C0710; begin end;
procedure TQ.V0; begin end;
procedure TQ.V1; begin end;
procedure TQ.V2; begin end;
procedure TQ.V3; begin end;
procedure TQ.V4; begin end;
procedure TQ.V5; begin end;
procedure TQ.V6; begin end;
procedure TQ.V7; begin end;
procedure TQ.V8; begin end;
procedure TQ.V9; begin end;
procedure TQ.V10; begin end;
procedure TQ.V11; begin end;
procedure TQ.V12; begin end;
procedure TQ.V13; begin end;
procedure TQ.V14; begin end;
procedure TQ.V15; begin end;
procedure TQ.V16; begin end;
procedure TQ.V17; begin end;
procedure TQ.V18; begin end;
procedure TQ.V19; begin end;
procedure TQ.V20; begin end;
procedure TQ.V21; begin end;
procedure TQ.V22; begin end;
procedure TQ.V23; begin end;
procedure TQ.V24; begin end;
procedure TQ.V25; begin end;
procedure TQ.V26; begin end;
procedure TQ.V27; begin end;
procedure TQ.V28; begin end;
procedure TQ.V29; begin end;
procedure TQ.V30; begin end;
procedure TQ.V31; begin end;
procedure TQ.V32; begin end;
procedure TQ.V33; begin end;
procedure TQ.V34; begin end;
procedure TQ.V35; begin end;
procedure TQ.V36(X: Integer); begin end;
procedure dep_004AFD84(A, B: Integer); stdcall; begin end;
procedure dep_004AFCDC; stdcall; begin end;
procedure dep_004AFC7C(A: Integer); stdcall; begin end;
procedure Outer;
var O: TObj; X: Integer;
  procedure sub_007827E4(var P: TC004BF33C; var Q: TQ; var F: TS8);
  begin
    if O.F120 then
    begin
      if P = nil then P := TC004BF33C.dep_004C05A4;
      if (0 in F) or (P.F8 = 0) then
      begin
        if P.F8 = 0 then P.dep_004C06C0;
        dep_004AFD84(P.F8, $1300);
        Q.V36(X);
        dep_004AFCDC;
        Exclude(F, 0);
      end;
      dep_004AFC7C(P.F8);
    end
    else
    begin
      if 0 in F then
      begin
        if (P <> nil) and (P.F8 <> 0) then P.dep_004C0710;
        Exclude(F, 0);
      end;
      Q.V36(X);
    end;
  end;
var P: TC004BF33C; Q: TQ; F: TS8;
begin
  sub_007827E4(P, Q, F);
end;
end.
