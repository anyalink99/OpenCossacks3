unit GB007EF538;
interface
type
TRP = procedure(R: TObject) of object;
TWP = procedure(W: TObject) of object;
TFl = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(const Name: AnsiString; ReadData: TRP; WriteData: TWP; HasData: Boolean); virtual;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TP = class(TObject)
  procedure dep_004C9AE0(Filer: TFl);
end;
TOSWAnimatedSprite = class(TP)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TL;
  procedure dep_007EF5E8(R: TObject);
  procedure dep_007EF58C(W: TObject);
  procedure DefineProperties(Filer: TFl);
end;
implementation
procedure TFl.V0; begin end;
procedure TFl.V1; begin end;
procedure TFl.V2(const Name: AnsiString; ReadData: TRP; WriteData: TWP; HasData: Boolean); begin end;
procedure TP.dep_004C9AE0(Filer: TFl); begin end;
procedure TOSWAnimatedSprite.dep_007EF5E8(R: TObject); begin end;
procedure TOSWAnimatedSprite.dep_007EF58C(W: TObject); begin end;
procedure TOSWAnimatedSprite.DefineProperties(Filer: TFl);
begin
  dep_004C9AE0(Filer);
  Filer.V2('SpriteAnimations', dep_007EF5E8, dep_007EF58C, FA0.FC > 0);
end;
end.