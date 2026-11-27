unit GB0072B780;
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
end;

TX = class(TObject)
  Pad: array[0..$58-5] of Byte;
  F58: TV;
  Pad2: array[0..$74-$5C-1] of Byte;
  F74: TV;
  Pad3: array[0..$98-$78-1] of Byte;
  F98: TV;
  Pad4: array[0..$AC-$9C-1] of Byte;
  FAC: array of array of Boolean;
  FB0: AnsiString;
  FB4: Integer;
  FB8: Integer;
  procedure sub_0072B780;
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
procedure TX.sub_0072B780;
begin
  F58.V4C;
  F74.V4C;
  F98.V4C;
  SetLength(FAC, 0, 0);
  FB0 := '';
  FB4 := 0;
  FB8 := 0;
end;
end.
