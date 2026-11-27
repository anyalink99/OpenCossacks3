unit GB0089EE78b;
interface
type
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
  procedure VS(const S: string); virtual;

end;
TY = class(TObject)
  Pad: array[0..$220-5] of Byte;
  F220: TV;
end;
TX = class(TObject)
  Pad: array[0..$300-5] of Byte;
  F300: TY;
  procedure M;
end;
function dep_00891364(var S: string; const T: string): Boolean;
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
procedure TV.VS(const S: string); begin end;
function dep_00891364(var S: string; const T: string): Boolean; begin Result := False; end;
procedure TX.M;
var S: string; B: Boolean;
begin
  B := dep_00891364(S, 'Open file');
  if B then F300.F220.VS(S);
end;
end.
