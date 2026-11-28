unit GB0088D04C;
interface
type
TG = record A: array[0..15] of Integer; end;
PG = ^TG;
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PG;
end;
TQ = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
end;
TR = class(TObject)
  function dep_004EF158: TQ;
end;
TF = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TR;
end;
TB8 = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure dep_004C06C0;
end;
TD004C2214 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  constructor dep_004C2214;
  procedure dep_004C29A4(T: Integer; L: Byte; F: Integer; var W, H: Integer);
end;
TD004C2214C = class of TD004C2214;
TX = class(TObject)
  Pad0: array[0..$B8-5] of Byte;
  FB8: TB8;
  Pad1: array[0..$F0-$BC-1] of Byte;
  FF0: TX;
  Pad2: array[0..$FC-$F4-1] of Byte;
  FFC: TF;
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
  procedure V21(B: TD004C2214; var F: Integer); virtual;
  procedure sub_0088D04C(P: TP);
end;
procedure dep_0088F8A8(const G: TG; A, B, C: Integer);
procedure dep_004AFB0C(A, B: Integer); stdcall;
procedure dep_004AFBDC(A, B: Integer); stdcall;
procedure dep_004AFBFC(A, B: Integer); stdcall;
procedure dep_004AFC4C(A, B, C: Integer); stdcall;
var dep_004C1FAC: TD004C2214C;
implementation
procedure dep_0088F8A8(const G: TG; A, B, C: Integer); begin end;
procedure dep_004AFB0C(A, B: Integer); stdcall; begin end;
procedure dep_004AFBDC(A, B: Integer); stdcall; begin end;
procedure dep_004AFBFC(A, B: Integer); stdcall; begin end;
procedure dep_004AFC4C(A, B, C: Integer); stdcall; begin end;
procedure TQ.V0; begin end;
procedure TQ.V1; begin end;
procedure TQ.V2; begin end;
procedure TQ.V3; begin end;
procedure TQ.V4; begin end;
function TQ.V5: Integer; begin Result := 0; end;
function TR.dep_004EF158: TQ; begin Result := nil; end;
procedure TB8.dep_004C06C0; begin end;
constructor TD004C2214.dep_004C2214; begin end;
procedure TD004C2214.dep_004C29A4(T: Integer; L: Byte; F: Integer; var W, H: Integer); begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.V14; begin end;
procedure TX.V15; begin end;
procedure TX.V16; begin end;
procedure TX.V17; begin end;
procedure TX.V18; begin end;
procedure TX.V19; begin end;
procedure TX.V20; begin end;
procedure TX.V21(B: TD004C2214; var F: Integer); begin end;
procedure TX.sub_0088D04C(P: TP);
var B: TD004C2214; W, H, Fmt: Integer;
begin
  if FFC <> nil then
    dep_0088F8A8(P.F64^, 0, $DE1, FFC.F18.dep_004EF158.V5)
  else if FF0 <> nil then
    FF0.sub_0088D04C(P)
  else if FB8.F8 = 0 then begin
    FB8.dep_004C06C0;
    dep_004AFB0C($DE1, FB8.F8);
    dep_004AFBDC($C50, $1102);
    dep_004AFBFC($CF5, 4);
    dep_004AFBFC($CF2, 0);
    dep_004AFBFC($CF3, 0);
    dep_004AFBFC($CF4, 0);
    dep_004AFC4C($DE1, $2801, $2703);
    dep_004AFC4C($DE1, $2800, $2601);
    B := dep_004C1FAC.dep_004C2214;
    try
      Fmt := $1908;
      V21(B, Fmt);
      W := B.F8;
      H := B.FC;
      B.dep_004C29A4($DE1, 5, Fmt, W, H);
    finally
      B.Free;
    end;
  end else
    dep_0088F8A8(P.F64^, 0, $DE1, FB8.F8);
end;
end.
