//552870 738 @Outer
unit GB00552870;
interface
type
TD004C05A4 = class(TObject)
  Pad: array[0..3] of Byte;
  F8: Cardinal;
  constructor dep_004C05A4;
  procedure dep_004C06C0;
end;
TD004C05A4C = class of TD004C05A4;
TSeg = class
  Pad: array[0..$B] of Byte;
  F10: Integer;
  F14: Integer;
end;
TL120 = class
  function dep_00425DDC: Integer;
  function dep_0055157C(I: Integer): TSeg;
end;
TP = class
  Pad0: array[0..$EC-4-1] of Byte;
  FEC: Byte;
  Pad1: array[0..$F8-$ED-1] of Byte;
  FF8: Byte;
  Pad2: array[0..$120-$F9-1] of Byte;
  F120: TL120;
  Pad3: array[0..$14C-$124-1] of Byte;
  F14C: Integer;
  procedure dep_00509CE0(var A);
end;
TV = class
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V48; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V50; virtual; abstract;
end;
TF60 = class
  function dep_004FB73C(M: Integer): TV;
end;
TItem = class
  Pad: array[0..$5B] of Byte;
  F60: TF60;
end;
TQ = class
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..$F] of Byte;
  F20: Integer;
  function dep_004FB0C0: Integer;
  procedure dep_004FB024(M: Integer);
  function dep_004FB2F0(J: Integer): TItem;
end;
TPL = class
  function dep_0089DF30(M: Integer): TD004C05A4;
  procedure dep_0089E030(M: Integer; O: TD004C05A4);
end;
var dep_004BF33C: TD004C05A4C;
var dep_004F6368: TClass;
procedure Outer;
implementation
constructor TD004C05A4.dep_004C05A4; begin end;
procedure TD004C05A4.dep_004C06C0; begin end;
function TL120.dep_00425DDC: Integer; begin Result := 0; end;
function TL120.dep_0055157C(I: Integer): TSeg; begin Result := nil; end;
procedure TP.dep_00509CE0(var A); begin end;
function TF60.dep_004FB73C(M: Integer): TV; begin Result := nil; end;
function TQ.dep_004FB0C0: Integer; begin Result := 0; end;
procedure TQ.dep_004FB024(M: Integer); begin end;
function TQ.dep_004FB2F0(J: Integer): TItem; begin Result := nil; end;
function TPL.dep_0089DF30(M: Integer): TD004C05A4; begin Result := nil; end;
procedure TPL.dep_0089E030(M: Integer; O: TD004C05A4); begin end;
procedure dep_004AFD84(A, B: Cardinal); stdcall; begin end;
procedure dep_004AFCDC; stdcall; begin end;
procedure Outer;
var PL: TPL; X: Integer; P: TP; Q: TQ; Lo, Hi: Integer;
  procedure dep_00552748(var A);
  begin
    PL := nil; X := 0; P := nil; Q := nil; Lo := 0; Hi := 0;
  end;
  procedure sub_00552870(var A);
  var I, J, K, M: Integer;
  begin
    if (P.FF8 = 0) and (P.FEC = 0) and (P.F120 <> nil) and (P.F120.dep_00425DDC > 0) then
    begin
      for I := 0 to P.F120.dep_00425DDC - 1 do
      begin
        Lo := (P.F120.dep_0055157C(I).F10 + (P.F14C - 1)) div P.F14C;
        Hi := (P.F120.dep_0055157C(I).F14 - (P.F14C - 1)) div P.F14C;
        for K := P.F120.dep_0055157C(I).F10 to P.F120.dep_0055157C(I).F14 do
        begin
          if K div P.F14C < Q.dep_004FB0C0 then
          begin
            M := K div P.F14C;
            if M > Hi then M := Hi
            else if M < Lo then M := Lo;
            if PL.dep_0089DF30(M) = nil then
              PL.dep_0089E030(M, dep_004BF33C.dep_004C05A4);
            if PL.dep_0089DF30(M).F8 = 0 then
            begin
              PL.dep_0089DF30(M).dep_004C06C0;
              if PL.dep_0089DF30(M).F8 <> 0 then
              begin
                dep_004AFD84(PL.dep_0089DF30(M).F8, $1300);
                Q.dep_004FB024(M);
                P.dep_00509CE0(A);
                if Q.F20 = 0 then
                  for J := 0 to Q.FC - 1 do
                    if Q.dep_004FB2F0(J) is dep_004F6368 then
                    begin
                      Q.dep_004FB2F0(J).F60.dep_004FB73C(M).V50;
                      Q.dep_004FB2F0(J).F60.dep_004FB73C(M).V48;
                    end;
                dep_004AFCDC;
              end;
            end;
          end;
        end;
      end;
    end
    else
      dep_00552748(A);
  end;
begin
  PL := nil; X := 0; P := nil; Q := nil; Lo := 0; Hi := 0;
  sub_00552870(X);
end;
end.
