unit C3PayloadMemory;
{ Exact original raw payload release policy, including its lack of managed
  string finalization. No new cleanup policy is silently inserted. }
{$ALIGN ON}{$MINENUMSIZE 4}{$R-}
interface
uses C3Types3DS;
procedure FreeChunkData(var Chunk:PChunk3DS);
implementation
uses C3Const3DS;
procedure FreeChunkData(var Chunk: PChunk3DS);

begin
  if Assigned(Chunk.Data.Dummy) then
  begin
    // do only care about Chunk.Data fields that contain other pointers
    // that need to be free
    case Chunk.Tag of
      MAT_SXP_TEXT_DATA,
      MAT_SXP_TEXT2_DATA,
      MAT_SXP_OPAC_DATA,
      MAT_SXP_BUMP_DATA,
      MAT_SXP_SPEC_DATA,
      MAT_SXP_SHIN_DATA,
      MAT_SXP_SELFI_DATA,
      MAT_SXP_TEXT_MASKDATA,
      MAT_SXP_TEXT2_MASKDATA,
      MAT_SXP_OPAC_MASKDATA,
      MAT_SXP_BUMP_MASKDATA,
      MAT_SXP_SPEC_MASKDATA,
      MAT_SXP_SHIN_MASKDATA,
      MAT_SXP_SELFI_MASKDATA,
      MAT_SXP_REFL_MASKDATA,
      PROC_DATA:
        FreeMem(Chunk.Data.IpasData.Data);
      POINT_ARRAY:
        FreeMem(Chunk.Data.PointArray.PointList);
      POINT_FLAG_ARRAY:
        FreeMem(Chunk.Data.PointFlagArray.FlagList);
      FACE_ARRAY:
        Freemem(Chunk.Data.FaceArray.FaceList);
      MSH_MAT_GROUP:
        FreeMem(Chunk.Data.MshMatGroup.FaceList);
      SMOOTH_GROUP:
        FreeMem(Chunk.Data.SmoothGroup.GroupList);
      TEX_VERTS:
        FreeMem(Chunk.Data.TexVerts.TextVertList);
      XDATA_ENTRY:
        FreeMem(Chunk.Data.XDataEntry.Data);
      POS_TRACK_TAG:
        begin
          FreeMem(Chunk.Data.PosTrackTag.KeyHdrList);
          Freemem(Chunk.Data.PosTrackTag.PositionList);
        end;
      COL_TRACK_TAG:
        begin
          FreeMem(Chunk.Data.ColTrackTag.KeyHdrList);
          FreeMem(Chunk.Data.ColTrackTag.ColorList);
        end;
      ROT_TRACK_TAG:
        begin
          FreeMem(Chunk.Data.RotTrackTag.KeyHdrList);
          FreeMem(Chunk.Data.RotTrackTag.RotationList);
        end;
      SCL_TRACK_TAG:
        begin
          FreeMem(Chunk.Data.ScaleTrackTag.KeyHdrList);
          FreeMem(Chunk.Data.ScaleTrackTag.ScaleList);
        end;
      MORPH_TRACK_TAG:
        begin
          FreeMem(Chunk.Data.MorphTrackTag.KeyHdrList);
          FreeMem(Chunk.Data.MorphTrackTag.MorphList);
        end;
      FOV_TRACK_TAG:
        begin
          FreeMem(Chunk.Data.FovTrackTag.KeyHdrList);
          FreeMem(Chunk.Data.FovTrackTag.FOVAngleList);
        end;
      ROLL_TRACK_TAG:
        begin
          FreeMem(Chunk.Data.RollTrackTag.KeyHdrList);
          FreeMem(Chunk.Data.RollTrackTag.RollAngleList);
        end;
      HOT_TRACK_TAG:
        begin
          FreeMem(Chunk.Data.HotTrackTag.KeyHdrList);
          FreeMem(Chunk.Data.HotTrackTag.HotspotAngleList);
        end;
      FALL_TRACK_TAG:
        begin
          FreeMem(Chunk.Data.FallTrackTag.KeyHdrList);
          FreeMem(Chunk.Data.FallTrackTag.FalloffAngleList);
        end;
      HIDE_TRACK_TAG:
        FreeMem(Chunk.Data.HideTrackTag.KeyHdrList);
    end; // case end
    // finally free the data chunk
    FreeMem(Chunk.Data.Dummy);
    Chunk.Data.Dummy := nil;
  end;
end;


end.
