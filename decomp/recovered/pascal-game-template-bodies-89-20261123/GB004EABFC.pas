//@TOSWPicFileImage.SetPictureFileName
unit GB004EABFC;
interface
type
TOSWPicFileImage = class(TObject)
  Pad: array[0..$38-5] of Byte;
  F38: AnsiString;
  F3C: Boolean;
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v34; virtual;
  procedure SetPictureFileName(const Value: AnsiString);
end;
implementation
procedure TOSWPicFileImage.v0; begin end;
procedure TOSWPicFileImage.v1; begin end;
procedure TOSWPicFileImage.v2; begin end;
procedure TOSWPicFileImage.v3; begin end;
procedure TOSWPicFileImage.v4; begin end;
procedure TOSWPicFileImage.v5; begin end;
procedure TOSWPicFileImage.v6; begin end;
procedure TOSWPicFileImage.v7; begin end;
procedure TOSWPicFileImage.v8; begin end;
procedure TOSWPicFileImage.v9; begin end;
procedure TOSWPicFileImage.v10; begin end;
procedure TOSWPicFileImage.v11; begin end;
procedure TOSWPicFileImage.v12; begin end;
procedure TOSWPicFileImage.v34; begin end;
procedure TOSWPicFileImage.SetPictureFileName(const Value: AnsiString);
begin
  if Value <> F38 then begin
    F38 := Value;
    F3C := False;
    v34;
  end;
end;
end.
