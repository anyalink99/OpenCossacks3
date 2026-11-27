unit GB004CEB38c;
interface
type
TP = class(TObject)
  Pad: array[0..$104-5] of Byte;
  F104: Boolean;
end;
TQ = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Integer;
end;
TB = class(TObject)
  Pad: array[0..$3C-5] of Byte;
  F3C: Byte;
  Pad2: array[0..$60-$3D-1] of Byte;
  F60: TQ;
  procedure V0; virtual;
  procedure V4; virtual;
  procedure V8; virtual;
  procedure VC; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40; virtual;
  procedure V44; virtual;
  procedure V48; virtual;
  function V4C(P: TP): Integer; virtual;
  procedure V50; virtual;
  procedure V54; virtual;
  procedure V58; virtual;
  procedure V5C; virtual;
  procedure V60; virtual;
  procedure V64; virtual;
  procedure V68; virtual;
  procedure V6C; virtual;
  procedure V70; virtual;
  procedure V74; virtual;
  procedure V78; virtual;
  procedure V7C; virtual;
  procedure V80; virtual;
  procedure V84; virtual;
  procedure V88; virtual;
  procedure V8C; virtual;
  procedure V90(P: TP); virtual;
  procedure V94; virtual;
  procedure V98; virtual;
  procedure V9C(A, B: Integer; P: TP); virtual;
end;
TX = class(TB)
  procedure V9C(A, B: Integer; P: TP); override;
  procedure sub_004CEB38(P: TP; B: Boolean; C: Boolean);
end;
procedure dep_004AFC7C(X: Integer); stdcall;
implementation
procedure dep_004AFC7C(X: Integer); stdcall; begin end;
procedure TB.V0; begin end;
procedure TB.V4; begin end;
procedure TB.V8; begin end;
procedure TB.VC; begin end;
procedure TB.V10; begin end;
procedure TB.V14; begin end;
procedure TB.V18; begin end;
procedure TB.V1C; begin end;
procedure TB.V20; begin end;
procedure TB.V24; begin end;
procedure TB.V28; begin end;
procedure TB.V2C; begin end;
procedure TB.V30; begin end;
procedure TB.V34; begin end;
procedure TB.V38; begin end;
procedure TB.V3C; begin end;
procedure TB.V40; begin end;
procedure TB.V44; begin end;
procedure TB.V48; begin end;
function TB.V4C(P: TP): Integer; begin end;
procedure TB.V50; begin end;
procedure TB.V54; begin end;
procedure TB.V58; begin end;
procedure TB.V5C; begin end;
procedure TB.V60; begin end;
procedure TB.V64; begin end;
procedure TB.V68; begin end;
procedure TB.V6C; begin end;
procedure TB.V70; begin end;
procedure TB.V74; begin end;
procedure TB.V78; begin end;
procedure TB.V7C; begin end;
procedure TB.V80; begin end;
procedure TB.V84; begin end;
procedure TB.V88; begin end;
procedure TB.V8C; begin end;
procedure TB.V90(P: TP); begin end;
procedure TB.V94; begin end;
procedure TB.V98; begin end;
procedure TB.V9C(A, B: Integer; P: TP); begin end;
procedure TX.V9C(A, B: Integer; P: TP); begin end;
procedure TX.sub_004CEB38(P: TP; B: Boolean; C: Boolean);
begin
  if B then begin
    if ((F3C and 1) <> 0) or P.F104 then V90(P)
    else dep_004AFC7C(V4C(P));
  end;
  if C then V9C(0, F60.FC - 1, P);
end;
end.
