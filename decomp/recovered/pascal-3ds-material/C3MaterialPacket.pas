unit C3MaterialPacket;
{ Selected GLScene Utils3DS routines, adapted to existing C3 reader/types.
  Historical source: Mike Lischke, GLScene; see provenance.json.
  ShowError is an uninstalled fixture boundary. }
{$C-}{$ALIGN ON}{$MINENUMSIZE 4}{$R-}
interface
uses Classes,SysUtils,C3File3DS,C3Types3DS,C3Const3DS,C3Utils3DS;
procedure InitBitmap(var Map: TBitmap3DS);
procedure InitMaterial(var Mat: TMaterial3DS);
function ReadPercentageChunk(Source: TFile3DS; Chunk: PChunk3DS): Single;
procedure GetBitmapChunk(const DataSource: TFile3DS; Chunk: PChunk3DS; var Bitmap: TBitmap3DS);
function ReadMatEntryChunk(Source: TFile3DS; MatEntry: PChunk3DS): TMaterial3DS;
implementation
procedure ShowError(ErrorMessage:String);begin raise Exception.Create(ErrorMessage);end;
procedure InitBitmap(var Map: TBitmap3DS);

begin
  FillChar(Map, SizeOf(Map), 0);
  with Map do
  begin
    UScale := 1;
    VScale := 1;
    Tint2.R := 1;
    Tint2.G := 1;
    Tint2.B := 1;
    RedTint.R := 1;
    GreenTint.G := 1;
    BlueTint.B := 1;
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure InitMaterial(var Mat: TMaterial3DS);

begin
  FillChar(Mat, SizeOf(Mat), 0);
  with Mat do
  begin
    WireSize := 1;
    Shading := stPhong;
    Reflect.AutoMap.Size := 100;
    Reflect.AutoMap.nthFrame := 1;
    InitBitmap(Texture.Map);
    InitBitmap(Texture.Mask);
    InitBitmap(Texture2.Map);
    InitBitmap(Texture2.Mask);
    InitBitmap(Opacity.Map);
    InitBitmap(Opacity.Mask);
    InitBitmap(Reflect.Map);
    InitBitmap(Reflect.Mask);
    InitBitmap(Bump.Map);
    InitBitmap(Bump.Mask);
    InitBitmap(SpecMap.Map);
    InitBitmap(SpecMap.Mask);
    InitBitmap(ShinMap.Map);
    InitBitmap(ShinMap.Mask);
    InitBitmap(IllumMap.Map);
    InitBitmap(IllumMap.Mask);
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
function ReadPercentageChunk(Source: TFile3DS; Chunk: PChunk3DS): Single;

var DataChunk : PChunk3DS;

begin
  DataChunk := FindChunk(Chunk, INT_PERCENTAGE);
  if Assigned(DataChunk) then
  begin
    Source.ReadChunkData(DataChunk);
    Result := DataChunk.Data.IntPercentage^ / 100;
    FreeChunkData(DataChunk);
  end
  else
  begin
    DataChunk := FindChunk(Chunk, FLOAT_PERCENTAGE);
    if Assigned(DataChunk) then
    begin
      Source.ReadChunkData(DataChunk);
      Result := DataChunk.Data.FloatPercentage^;
      FreeChunkData(DataChunk);
    end
    else Result := 0;
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure GetBitmapChunk(const DataSource: TFile3DS; Chunk: PChunk3DS; var Bitmap: TBitmap3DS);

var Current : PChunk3DS;

begin
  Current := Chunk.Children;
  while Assigned(Current) do
  begin
    with Bitmap do
    begin
      case Current.Tag of
        INT_PERCENTAGE:
          begin
            DataSource.ReadChunkData(Current);
            Percent := Current.Data.IntPercentage^ / 100;
            FreeChunkData(Current);
          end;
        FLOAT_PERCENTAGE:
          begin
            DataSource.ReadChunkData(Current);
            Percent := Current.Data.FloatPercentage^;
            FreeChunkData(Current);
          end;
        MAT_MAPNAME:
          begin
            DataSource.ReadChunkData(Current);
            Name := Current.Data.MatMapname^;
            FreeChunkData(Current);
          end;
        MAT_MAP_TILING:
          begin
            DataSource.ReadChunkData(Current);
            if (Current.Data.MatMapTiling^ and TEX_DECAL) <> 0 then
              if (Current.Data.MatMapTiling^ and TEX_NOWRAP) <> 0 then Tiling := ttDecal
                                                                  else Tiling := ttBoth
                                                               else tiling := ttTile;
            IgnoreAlpha := (Current.Data.MatMapTiling^ and TEX_DONT_USE_ALPHA) <> 0;
            if (Current.Data.MatMapTiling^ and TEX_SAT) <> 0 then Filter := ftSummedArea
                                                             else Filter := ftPyramidal;
            Mirror := (Current.Data.MatMapTiling^ and TEX_MIRROR) <> 0;
            Negative := (Current.Data.MatMapTiling^ and TEX_INVERT) <> 0;
            if (Current.Data.MatMapTiling^ and TEX_TINT) <> 0 then
              if (Current.Data.MatMapTiling^ and TEX_ALPHA_SOURCE) <> 0 then Source := ttAlphaTint
                                                                        else Source := ttRGBLumaTint
                                                              else
                if (Current.Data.MatMapTiling^ and TEX_RGB_TINT) <> 0 then Source := ttRGBTint
                                                                      else
                  if (Current.Data.MatMapTiling^ and TEX_ALPHA_SOURCE) <> 0 then Source := ttAlpha
                                                                            else source := ttRGB;
            FreeChunkData(Current);
          end;
        MAT_MAP_USCALE:
          begin
            DataSource.ReadChunkData(Current);
            UScale := Current.Data.MatMapUScale^;
            FreeChunkData(Current);
          end;
        MAT_MAP_VSCALE:
          begin
            DataSource.ReadChunkData(Current);
            VScale := Current.Data.MatMapVScale^;
            FreeChunkData(Current);
          end;
        MAT_MAP_UOFFSET:
          begin
            DataSource.ReadChunkData(Current);
            UOffset := Current.Data.MatMapUOffset^;
            FreeChunkData(Current);
          end;
        MAT_MAP_VOFFSET:
          begin
            DataSource.ReadChunkData(Current);
            VOffset := Current.Data.MatMapVOffset^;
            FreeChunkData(Current);
          end;
        MAT_MAP_ANG:
          begin
            DataSource.ReadChunkData(Current);
            Rotation := Current.Data.MatMapAng^;
            FreeChunkData(Current);
          end;
        MAT_BUMP_PERCENT:
          ; // value is really stored in TMaterial3DS structure
        MAT_MAP_COL1:
          begin
            DataSource.ReadChunkData(Current);
            Tint1.R := Current.Data.MatMapCol1.Red / 255;
            Tint1.G := Current.Data.MatMapCol1.Green / 255;
            Tint1.B := Current.Data.MatMapCol1.Blue / 255;
            FreeChunkData(Current);
          end;
        MAT_MAP_COL2:
          begin
            DataSource.ReadChunkData(Current);
            Tint2.R := Current.Data.MatMapCol2.Red / 255;
            Tint2.G := Current.Data.MatMapCol2.Green / 255;
            Tint2.B := Current.Data.MatMapCol2.Blue / 255;
            FreeChunkData(Current);
          end;
        MAT_MAP_RCOL:
          begin
            DataSource.ReadChunkData(Current);
            RedTint.R := Current.Data.MatMapRCol.Red / 255;
            RedTint.G := Current.Data.MatMapRCol.Green / 255;
            RedTint.B := Current.Data.MatMapRCol.Blue / 255;
            FreeChunkData(Current);
          end;
        MAT_MAP_GCOL:
          begin
            DataSource.ReadChunkData(Current);
            GreenTint.R := Current.Data.MatMapGCol.Red / 255;
            GreenTint.G := Current.Data.MatMapGCol.Green / 255;
            GreenTint.B := Current.Data.MatMapGCol.Blue / 255;
            FreeChunkData(Current);
          end;
        MAT_MAP_BCOL:
          begin
            DataSource.ReadChunkData(Current);
            BlueTint.R := Current.Data.MatMapBCol.Red / 255;
            BlueTint.G := Current.Data.MatMapBCol.Green / 255;
            BlueTint.B := Current.Data.MatMapBCol.Blue / 255;
            FreeChunkData(Current);
          end;
        MAT_MAP_TEXBLUR:
          begin
            DataSource.ReadChunkData(Current);
            Blur := Current.Data.MatMapTexBlur^; // float percents
            FreeChunkData(Current);
          end;
      end; // case Current.Tag of
      Current := Current.Sibling;
    end; // with Bitmap do
  end; // while Assigned(Current) do
end;

//---------------------------------------------------------------------------------------------------------------------
function ReadMatEntryChunk(Source: TFile3DS; MatEntry: PChunk3DS): TMaterial3DS;

var Current,
    DataChunk,
    Color: PChunk3DS;
    MatColor: PFColor3DS;

begin
  if MatEntry.Tag <> MAT_ENTRY then ShowError(Error3DS_INVALID_CHUNK);
  InitMaterial(Result);

  with Result do
  begin
    Current := MatEntry.Children;
    while Assigned(Current) do
    begin
      if (Current.Tag and $FF00) <> $8000 then // ignore xdata
        case Current.Tag of
          MAT_NAME:
            begin
              Source.ReadChunkData(Current);
              Name := Current.Data.MatName^;
              FreeChunkData(Current);
            end;
          MAT_AMBIENT,
          MAT_DIFFUSE,
          MAT_SPECULAR:
            begin
              case Current.Tag of
                MAT_DIFFUSE:
                  MatColor := @Diffuse;
                MAT_SPECULAR:
                  MatColor := @Specular;
              else
                MatColor := @Ambient; // MAT_AMBIENT
              end;
              Color := FindChunk(Current, COLOR_24);
              if Assigned(color) then begin
                 Source.ReadChunkData(Color);
                 MatColor.R := Color.Data.Color24.Red / 255;
                 MatColor.G := Color.Data.Color24.Green / 255;
                 MatColor.B := Color.Data.Color24.Blue / 255;
                 FreeChunkData(Color);
              end;
              Color := FindChunk(Current, COLOR_F);
              if Assigned(Color) then begin
                 Source.ReadChunkData(Color);
                 MatColor.R := Color.Data.Colorf.Red ;
                 MatColor.G := Color.Data.Colorf.Green ;
                 MatColor.B := Color.Data.Colorf.Blue ;
                 FreeChunkData(Color);
              end;
              Color := FindChunk(Current, LIN_COLOR_24);
              if Assigned(Color) then
              begin
                Source.ReadChunkData(Color);
                MatColor.R := Color.Data.LinColor24.Red / 255;
                MatColor.G := Color.Data.LinColor24.Green / 255;
                MatColor.B := Color.Data.LinColor24.Blue / 255;
                FreeChunkData(Color);
              end;
            end;
          MAT_SHININESS:
            Shininess := ReadPercentageChunk(Source, Current);
          MAT_SHIN2PCT:
            ShinStrength := ReadPercentageChunk(Source, Current);
          MAT_SHIN3PCT:
            ; // just skip for now
          MAT_REFBLUR:
            Blur := ReadPercentageChunk(Source, Current);
          MAT_TRANSPARENCY:
            Transparency := ReadPercentageChunk(Source, Current);
          MAT_XPFALL:
            TransFalloff := ReadPercentageChunk(Source, Current);
          MAT_SELF_ILPCT:
            SelfIllumPct := ReadPercentageChunk(Source, Current);
          MAT_WIRE:
            Shading := stWire;
          MAT_WIREABS:
            UseWireAbs := True;
          MAT_XPFALLIN:
            Transparency := -Transparency;
          MAT_WIRESIZE:
            begin
              Source.ReadChunkData(Current);
              WireSize := Current.Data.MatWireSize^;
              FreeChunkData(Current);
            end;
          MAT_USE_XPFALL:
            UseFall := True;
          MAT_USE_REFBLUR:
            Useblur := True;
          MAT_SELF_ILLUM:
            SelfIllum := True;
          MAT_TWO_SIDE:
            TwoSided := True;
          MAT_ADDITIVE:
            Additive := True;
          MAT_SHADING:
            begin
              Source.ReadChunkData(Current);
              Shading := TShadeType3DS(Current.Data.MatShading^);
              FreeChunkData(Current);
            end;
          MAT_FACEMAP:
            FaceMap := True;
          MAT_PHONGSOFT:
            Soften := True;
          MAT_TEXMAP:
            GetBitmapChunk(Source, Current, Texture.Map);
          MAT_TEXMASK:
            GetBitmapChunk(Source, Current, Texture.Mask);
          MAT_TEX2MAP:
            GetBitmapChunk(Source, Current, Texture2.Map);
          MAT_TEX2MASK:
            GetBitmapChunk(Source, Current, Texture2.Mask);
          MAT_OPACMAP:
            GetBitmapChunk(Source, Current, Opacity.Map);
          MAT_OPACMASK:
            GetBitmapChunk(Source, Current, Opacity.Mask);
          MAT_REFLMAP:
            GetBitmapChunk(Source, Current, Reflect.Map);
          MAT_ACUBIC:
            begin
              Source.ReadChunkData(Current);
              Reflect.UseAuto := True;
              Reflect.AutoMap.FirstFrame := (Current.Data.MatAcubic.Flags and ACubicFirst3DS) <> 0;
              Reflect.AutoMap.Flat := (Current.Data.MatAcubic.Flags and ACubicFlat3DS) <> 0;
              Reflect.AutoMap.Size := Current.Data.MatAcubic.MapSize;
              Reflect.AutoMap.nthFrame := Current.Data.MatAcubic.FrameInterval;
              FreeChunkData(Current);
            end;
          MAT_REFLMASK:
            GetBitmapChunk(Source, Current, Reflect.Mask);
          MAT_BUMPMAP:
            begin
              GetBitmapChunk(Source, Current, Bump.Map);
              DataChunk := FindChunk(Current, MAT_BUMP_PERCENT);
              if Assigned(DataChunk) then
              begin
                Source.ReadChunkData(DataChunk);
                Bump.Map.Percent := DataChunk.Data.MatBumpPercent^ / 100;
                FreeChunkData(DataChunk);
              end;
            end;
          MAT_BUMPMASK:
            GetBitmapChunk(Source, Current, Bump.Mask);
          MAT_SPECMAP:
            GetBitmapChunk(Source, Current, SpecMap.Map);
          MAT_SPECMASK:
            GetBitmapChunk(Source, Current, SpecMap.Mask);
          MAT_SHINMAP:
            GetBitmapChunk(Source, Current, ShinMap.Map);
          MAT_SHINMASK:
            GetBitmapChunk(Source, Current, Shinmap.Mask);
          MAT_SELFIMAP:
            GetBitmapChunk(Source, Current, IllumMap.Map);
          MAT_SELFIMASK:
            GetBitmapChunk(Source, Current, IllumMap.Mask);
          MAT_SXP_TEXT_DATA:
            begin
              Source.ReadChunkData(Current);
              Texture.Map.DataSize := Current.Data.IpasData.Size;
              Texture.Map.Data := Current.Data.IpasData.Data;
              // avoid releasing the data memory
              Current.Data.IpasData.Data := nil;
              FreeChunkData(Current);
            end;
          MAT_SXP_TEXT_MASKDATA:
            begin
              Source.ReadChunkData(Current);
              Texture.Mask.DataSize := Current.Data.IpasData.Size;
              Texture.Mask.Data := Current.Data.IpasData.Data;
              Current.Data.IpasData.Data := nil;
              FreeChunkData(Current);
            end;
          MAT_SXP_TEXT2_DATA:
            begin
              Source.ReadChunkData(Current);
              Texture2.Map.DataSize := Current.Data.IpasData.Size;
              Texture2.Map.Data := Current.Data.IpasData.Data;
              Current.Data.IpasData.Data := nil;
              FreeChunkData(Current);
            end;
          MAT_SXP_TEXT2_MASKDATA:
            begin
              Source.ReadChunkData(Current);
              Texture2.Mask.DataSize := Current.Data.IpasData.Size;
              Texture2.Mask.Data := Current.Data.IpasData.Data;
              Current.Data.IpasData.Data := nil;
              FreeChunkData(Current);
            end;
          MAT_SXP_OPAC_DATA:
            begin
              Source.ReadChunkData(Current);
              Opacity.Map.DataSize := Current.Data.IpasData.Size;
              Opacity.Map.Data := Current.Data.IpasData.Data;
              Current.Data.IpasData.Data := nil;
              FreeChunkData(Current);
            end;
          MAT_SXP_OPAC_MASKDATA:
            begin
              Source.ReadChunkData(Current);
              Opacity.Mask.DataSize := Current.Data.IpasData.Size;
              Opacity.Mask.Data := Current.Data.IpasData.Data;
              Current.Data.IpasData.Data := nil;
              FreeChunkData(Current);
            end;
          MAT_SXP_REFL_MASKDATA:
            begin
              Source.ReadChunkData(Current);
              Reflect.Mask.DataSize := Current.Data.IpasData.Size;
              Reflect.Mask.Data := Current.Data.IpasData.Data;
              Current.Data.IpasData.Data := nil;
              FreeChunkData(Current);
            end;
          MAT_SXP_BUMP_DATA:
            begin
              Source.ReadChunkData(Current);
              Bump.Map.DataSize := Current.Data.IpasData.Size;
              Bump.Map.Data := Current.Data.IpasData.Data;
              Current.Data.IpasData.Data := nil;
              FreeChunkData(Current);
           end;
          MAT_SXP_BUMP_MASKDATA:
            begin
              Source.ReadChunkData(Current);
              Bump.Mask.DataSize := Current.Data.IpasData.Size;
              Bump.Mask.Data := Current.Data.IpasData.Data;
              Current.Data.IpasData.Data := nil;
              FreeChunkData(Current);
            end;
          MAT_SXP_SPEC_DATA:
            begin
              Source.ReadChunkData(Current);
              SpecMap.Map.DataSize := Current.Data.IpasData.Size;
              SpecMap.Map.Data := Current.Data.IpasData.Data;
              Current.Data.IpasData.Data := nil;
              FreeChunkData(Current);
            end;
          MAT_SXP_SPEC_MASKDATA:
            begin
              Source.ReadChunkData(Current);
              Specmap.Mask.DataSize := Current.Data.IpasData.Size;
              Specmap.Mask.Data := Current.Data.IpasData.Data;
              Current.Data.IpasData.Data := nil;
              FreeChunkData(Current);
            end;
          MAT_SXP_SHIN_DATA:
            begin
              Source.ReadChunkData(Current);
              ShinMap.Map.DataSize := Current.Data.IpasData.Size;
              ShinMap.Map.Data := Current.Data.IpasData.Data;
              Current.Data.IpasData.Data := nil;
              FreeChunkData(Current);
            end;
          MAT_SXP_SHIN_MASKDATA:
            begin
              Source.ReadChunkData(Current);
              ShinMap.Mask.DataSize := Current.Data.IpasData.Size;
              ShinMap.Mask.Data := Current.Data.IpasData.Data;
              Current.Data.IpasData.Data := nil;
              FreeChunkData(Current);
            end;
          MAT_SXP_SELFI_DATA:
            begin
              Source.ReadChunkData(Current);
              IllumMap.Map.DataSize := Current.Data.IpasData.Size;
              IllumMap.Map.Data := Current.Data.IpasData.Data;
              Current.Data.IpasData.Data := nil;
              FreeChunkData(Current);
           end;
          MAT_SXP_SELFI_MASKDATA:
            begin
              Source.ReadChunkData(Current);
              IllumMap.Mask.DataSize := Current.Data.IpasData.Size;
              IllumMap.Mask.Data := Current.Data.IpasData.Data;
              Current.Data.IpasData.Data := nil;
              FreeChunkData(Current);
            end;
          MAT_DECAL:
            ; // don't know what do to with it
        else
          ShowError(Error3DS_INVALID_CHUNK)
        end;
      Current := Current.Sibling;
    end; // while Assigned(Current) do
  end; // with Result do
end;

//---------------------------------------------------------------------------------------------------------------------
end.
