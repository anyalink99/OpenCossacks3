unit GB00596CCC;
interface
type
TRec = record A, B: Integer end;
TV = class(TObject)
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
  procedure V4C; virtual;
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
  procedure V90; virtual;
  procedure V94; virtual;
  procedure V98(const P: TRec; B: Boolean; C: Boolean); virtual;
end;
TL = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TV;
end;
TX = class(TObject)
  Pad: array[0..$8-5] of Byte;
  F8: Boolean;
  Pad2: array[0..$14-$9-1] of Byte;
  F14: TL;
  procedure sub_00596CCC(const P: TRec; B: Boolean; C: Boolean);
end;
implementation
procedure TV.V0; begin end;
procedure TV.V4; begin end;
procedure TV.V8; begin end;
procedure TV.VC; begin end;
procedure TV.V10; begin end;
procedure TV.V14; begin end;
procedure TV.V18; begin end;
procedure TV.V1C; begin end;
procedure TV.V20; begin end;
procedure TV.V24; begin end;
procedure TV.V28; begin end;
procedure TV.V2C; begin end;
procedure TV.V30; begin end;
procedure TV.V34; begin end;
procedure TV.V38; begin end;
procedure TV.V3C; begin end;
procedure TV.V40; begin end;
procedure TV.V44; begin end;
procedure TV.V48; begin end;
procedure TV.V4C; begin end;
procedure TV.V50; begin end;
procedure TV.V54; begin end;
procedure TV.V58; begin end;
procedure TV.V5C; begin end;
procedure TV.V60; begin end;
procedure TV.V64; begin end;
procedure TV.V68; begin end;
procedure TV.V6C; begin end;
procedure TV.V70; begin end;
procedure TV.V74; begin end;
procedure TV.V78; begin end;
procedure TV.V7C; begin end;
procedure TV.V80; begin end;
procedure TV.V84; begin end;
procedure TV.V88; begin end;
procedure TV.V8C; begin end;
procedure TV.V90; begin end;
procedure TV.V94; begin end;
procedure TV.V98(const P: TRec; B: Boolean; C: Boolean); begin end;
function TL.dep_0089DF30(I: Integer): TV; begin Result := nil; end;
procedure TX.sub_00596CCC(const P: TRec; B: Boolean; C: Boolean);
var I: Integer;
begin
  if F8 then
    for I := 0 to F14.FC - 1 do
      F14.dep_0089DF30(I).V98(P, B, C);
end;
end.
