unit GB00778058d;
interface
type
TR = class(TObject)
  Pad: array[0..$64-5] of Byte;
  F64: Boolean;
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
  procedure V98(A, B, C: Integer); virtual;
end;
TO1 = class(TObject)
  Pad: array[0..$E8-5] of Byte;
  FE8: TR;
end;
TX = class(TObject)
  Pad: array[0..$100-5] of Byte;
  F100: TO1;
  procedure sub_00778058(A, B: Integer);
end;
implementation
procedure TR.V0; begin end; procedure TR.V4; begin end; procedure TR.V8; begin end; procedure TR.VC; begin end;
procedure TR.V10; begin end; procedure TR.V14; begin end; procedure TR.V18; begin end; procedure TR.V1C; begin end;
procedure TR.V20; begin end; procedure TR.V24; begin end; procedure TR.V28; begin end; procedure TR.V2C; begin end;
procedure TR.V30; begin end; procedure TR.V34; begin end; procedure TR.V38; begin end; procedure TR.V3C; begin end;
procedure TR.V40; begin end; procedure TR.V44; begin end; procedure TR.V48; begin end; procedure TR.V4C; begin end;
procedure TR.V50; begin end; procedure TR.V54; begin end; procedure TR.V58; begin end; procedure TR.V5C; begin end;
procedure TR.V60; begin end; procedure TR.V64; begin end; procedure TR.V68; begin end; procedure TR.V6C; begin end;
procedure TR.V70; begin end; procedure TR.V74; begin end; procedure TR.V78; begin end; procedure TR.V7C; begin end;
procedure TR.V80; begin end; procedure TR.V84; begin end; procedure TR.V88; begin end; procedure TR.V8C; begin end;
procedure TR.V90; begin end; procedure TR.V94; begin end;
procedure TR.V98(A, B, C: Integer); begin end;
procedure TX.sub_00778058(A, B: Integer);
begin
  if (F100 <> nil) and F100.FE8.F64 then
    F100.FE8.V98(B * 1, 0, 0);
end;
end.
