library GameTemplateBodies220;
uses
  GB004A2328_P0,
  GB004A2354_P0,
  GB004A2370_P0,
  GB004A238C_P0,
  GB004A2430_P0,
  GB004A249C_P0,
  GB004A257C_P0,
  GB004A2630_P0,
  GB004A264C_P0,
  GB004A2694_P0,
  GB004A2784_P0,
  GB004A2868_P0,
  GB004A28D4_P0,
  GB004A2A20_P0,
  GB004A2D38_P0,
  GB004A2DF4_P0,
  GB004A2F68_P0,
  GB004A3084_P0,
  GB004A31C8_P0,
  GB004A31E0_P0,
  GB004A31FC_P0,
  GB004A3214_P0,
  GB004A3224_P0,
  GB004A3308_P0,
  GB004A3384_P0,
  GB004A34A0_P0,
  GB004A3528_P0,
  GB004A3564_P0,
  GB004A357C_P0,
  GB004A359C_P0,
  GB004A35B4_P0,
  GB004A35F4_P0,
  GB004A36AC_P0,
  GB004A36CC_P0,
  GB004A36F8_P0,
  GB004A3830_P0,
  GB004A3858_P0,
  GB004A389C_P0,
  GB004A38F4_P0,
  GB004A3930_P0,
  GB004A3988_P0,
  GB004A399C_P0,
  GB004A405C_P0,
  GB004A4438_P0,
  GB004A4A50_P0,
  GB004A57F4_P0,
  GB004A5DCC_P0,
  GB004A63D4_P0,
  GB004A63E4_P0,
  GB004A648C_P0,
  GB004A64E4_P0,
  GB004A6520_P0,
  GB004A6624_P0,
  GB004A6634_P0,
  GB004A6644_P0,
  GB004A67B8_P0,
  GB004A6810_P0,
  GB004A6828_P0,
  GB004A6838_P0,
  GB004A6914_P0,
  GB004A6924_P0,
  GB004A6934_P0,
  GB004A6970_P0,
  GB004A698C_P0,
  GB004A69AC_P0,
  GB004A69CC_P0,
  GB004A69D8_P0,
  GB004A69FC_P0,
  GB004A6A5C_P0,
  GB004A6A6C_P0,
  GB004A6AA0_P0,
  GB004A6E64_P0,
  GB004A6F88_P0,
  GB0054F1F4_P1,
  GB0054F1FC_P1,
  GB0054F204_P1,
  GB0054F220_P1,
  GB004AA6F8_P1,
  GB00777C80_P1,
  GB00567298_P1,
  GB00509B78_P1,
  GB004EE6E0_P2,
  GB00515CB4_P2,
  GB00515D58_P2,
  GB00515D8C_P2,
  GB00515DC0_P2,
  GB006BCEBC_P2,
  GB00891784_P2,
  GB0041318C_P3,
  GB004131A4_P3,
  GB004131DC_P3,
  GB0041399C_P3B,
  GB00413E00_P3,
  GB00413F84_P3,
  GB00413FDC_P3,
  GB00414034_P3,
  GB004140A0_P3,
  GB0041410C_P3,
  GB00414238_P3,
  GB004142A0_P3,
  GB00414308_P3,
  GB00414384_P3,
  GB00414400_P3,
  GB00414538_P3,
  GB004145A0_P3,
  GB0041461C_P3,
  GB0050DFE0_P3,
  GB00554F78_P3,
  GB0073DBF4_P3,
  GB0074155C_P3,
  GB004AEF40_P4,
  GB0070EF3C_P4,
  GB008D3E68_P4,
  GB00579518_P4,
  GB0060E0AC_P5,
  GB004092E0_P5,
  GB004095F4_P5,
  GB00835DB4_P5,
  GB00406270_P6,
  GB00406488_P6,
  GB004065A4_P6,
  GB00414C68_P6,
  GB004C21B8_P6,
  GB004C21F4_P6,
  GB007EF830_P6,
  GB008E50DC_P6,
  GB008E50EC_P6;
var Keep: array[0..126] of Pointer;
begin
  Keep[0] := @GB004A2328_P0.RstVector;
  Keep[1] := @GB004A2354_P0.VectorAdd;
  Keep[2] := @GB004A2370_P0.VectorAdd;
  Keep[3] := @GB004A238C_P0.VectorAdd;
  Keep[4] := @GB004A2430_P0.AddVector;
  Keep[5] := @GB004A249C_P0.VectorArrayAdd;
  Keep[6] := @GB004A257C_P0.VectorSubtract;
  Keep[7] := @GB004A2630_P0.SubtractVector;
  Keep[8] := @GB004A264C_P0.SubtractVector;
  Keep[9] := @GB004A2694_P0.CombineVector;
  Keep[10] := @GB004A2784_P0.CombineVector;
  Keep[11] := @GB004A2868_P0.CombineVector;
  Keep[12] := @GB004A28D4_P0.VectorCombine;
  Keep[13] := @GB004A2A20_P0.PointProject;
  Keep[14] := @GB004A2D38_P0.VectorLerp;
  Keep[15] := @GB004A2DF4_P0.VectorLerp;
  Keep[16] := @GB004A2F68_P0.VectorArrayLerp_3DNow;
  Keep[17] := @GB004A3084_P0.VectorArrayLerp_3DNow;
  Keep[18] := @GB004A31C8_P0.VectorLength;
  Keep[19] := @GB004A31E0_P0.VectorLength;
  Keep[20] := @GB004A31FC_P0.VectorLength;
  Keep[21] := @GB004A3214_P0.VectorLengthXZ;
  Keep[22] := @GB004A3224_P0.VectorLength;
  Keep[23] := @GB004A3308_P0.VectorNormalize;
  Keep[24] := @GB004A3384_P0.NormalizeVectorArray;
  Keep[25] := @GB004A34A0_P0.VectorNormalize;
  Keep[26] := @GB004A3528_P0.VectorAngleCosine;
  Keep[27] := @GB004A3564_P0.VectorNegate;
  Keep[28] := @GB004A357C_P0.VectorNegate;
  Keep[29] := @GB004A359C_P0.NegateVector;
  Keep[30] := @GB004A35B4_P0.NegateVector;
  Keep[31] := @GB004A35F4_P0.ScaleVector;
  Keep[32] := @GB004A36AC_P0.VectorScale;
  Keep[33] := @GB004A36CC_P0.VectorScale;
  Keep[34] := @GB004A36F8_P0.VectorScale;
  Keep[35] := @GB004A3830_P0.VectorEquals;
  Keep[36] := @GB004A3858_P0.VectorEquals;
  Keep[37] := @GB004A389C_P0.AffineVectorEquals;
  Keep[38] := @GB004A38F4_P0.VectorSpacing;
  Keep[39] := @GB004A3930_P0.VectorDistance;
  Keep[40] := @GB004A3988_P0.VectorDistance2XZ;
  Keep[41] := @GB004A399C_P0.VectorDistance2XZ;
  Keep[42] := @GB004A405C_P0.MatrixMultiply;
  Keep[43] := @GB004A4438_P0.MatrixMultiply;
  Keep[44] := @GB004A4A50_P0.VectorTransform;
  Keep[45] := @GB004A57F4_P0.PlaneEvaluatePoint;
  Keep[46] := @GB004A5DCC_P0.QuaternionMake;
  Keep[47] := @GB004A63D4_P0.Log2;
  Keep[48] := @GB004A63E4_P0.IntPower;
  Keep[49] := @GB004A648C_P0.Power;
  Keep[50] := @GB004A64E4_P0.DegToRad;
  Keep[51] := @GB004A6520_P0.RadToDeg;
  Keep[52] := @GB004A6624_P0.SinCos;
  Keep[53] := @GB004A6634_P0.SinCos;
  Keep[54] := @GB004A6644_P0.SinCos;
  Keep[55] := @GB004A67B8_P0.ArcCos;
  Keep[56] := @GB004A6810_P0.ArcSin;
  Keep[57] := @GB004A6828_P0.ArcTan2;
  Keep[58] := @GB004A6838_P0.ArcTan2;
  Keep[59] := @GB004A6914_P0.Tan;
  Keep[60] := @GB004A6924_P0.Tan;
  Keep[61] := @GB004A6934_P0.RSqrt;
  Keep[62] := @GB004A6970_P0.RLength;
  Keep[63] := @GB004A698C_P0.Trunc;
  Keep[64] := @GB004A69AC_P0.Int;
  Keep[65] := @GB004A69CC_P0.Int;
  Keep[66] := @GB004A69D8_P0.Frac;
  Keep[67] := @GB004A69FC_P0.Frac;
  Keep[68] := @GB004A6A5C_P0.Round;
  Keep[69] := @GB004A6A6C_P0.Ceil;
  Keep[70] := @GB004A6AA0_P0.Floor;
  Keep[71] := @GB004A6E64_P0.ClampValue;
  Keep[72] := @GB004A6F88_P0.DivMod;
  Keep[73] := @GB0054F1F4_P1.IsVertexMarked;
  Keep[74] := @GB0054F1FC_P1.MarkVertex;
  Keep[75] := @GB0054F204_P1.StoreSmoothIndex;
  Keep[76] := @GB0054F220_P1.GetSmoothIndex;
  Keep[77] := @GB004AA6F8_P1.IntegerSearch;
  Keep[78] := @GB00777C80_P1.THorizonRender.sub_00777C80;
  Keep[79] := @GB00567298_P1.TXLODActor.sub_00567298;
  Keep[80] := @GB00509B78_P1.TOSWBaseMesh.PerformAutoScaling;
  Keep[81] := @GB004EE6E0_P2.TOSWTextureEx.NotifyChange;
  Keep[82] := @GB00515CB4_P2.TOSWSoundManager.SetMasterVolume;
  Keep[83] := @GB00515D58_P2.TOSWSoundManager.SetDistanceFactor;
  Keep[84] := @GB00515D8C_P2.TOSWSoundManager.SetRollOffFactor;
  Keep[85] := @GB00515DC0_P2.TOSWSoundManager.SetDopplerFactor;
  Keep[86] := @GB006BCEBC_P2.RotateLeft;
  Keep[87] := @GB00891784_P2.ReadTimeStampCounter;
  Keep[88] := @GB0041318C_P3.IsCPUID_Available;
  Keep[89] := @GB004131A4_P3.IsFPU_Available;
  Keep[90] := @GB004131DC_P3.GetCPUID;
  Keep[91] := @GB0041399C_P3B.GetFastCodeTarget;
  Keep[92] := @GB00413E00_P3.Backwards_IA32;
  Keep[93] := @GB00413F84_P3.SmallAlignedSSEMove;
  Keep[94] := @GB00413FDC_P3.SmallUnalignedSSEMove;
  Keep[95] := @GB00414034_P3.LargeAlignedSSEMove;
  Keep[96] := @GB004140A0_P3.LargeUnalignedSSEMove;
  Keep[97] := @GB0041410C_P3.LargeSSEMove;
  Keep[98] := @GB00414238_P3.SmallAlignedSSE2Move;
  Keep[99] := @GB004142A0_P3.SmallUnalignedSSE2Move;
  Keep[100] := @GB00414308_P3.LargeAlignedSSE2Move;
  Keep[101] := @GB00414384_P3.LargeUnalignedSSE2Move;
  Keep[102] := @GB00414400_P3.LargeSSE2Move;
  Keep[103] := @GB00414538_P3.SmallUnalignedSSE3Move;
  Keep[104] := @GB004145A0_P3.LargeUnalignedSSE3Move;
  Keep[105] := @GB0041461C_P3.LargeSSE3Move;
  Keep[106] := @GB0050DFE0_P3.CrossProduct2D;
  Keep[107] := @GB00554F78_P3.ArcTan2Single;
  Keep[108] := @GB0073DBF4_P3.TFlagHolder.ClearFlag;
  Keep[109] := @GB0074155C_P3.TFlagHolder.ClearFlag;
  Keep[110] := @GB004AEF40_P4.GetCallerReturnAddress;
  Keep[111] := @GB0070EF3C_P4.dep_00705980;
  Keep[112] := @GB008D3E68_P4.dep_004081EC;
  Keep[113] := @GB00579518_P4.dep_004BFA28;
  Keep[114] := @GB0060E0AC_P5.UIntToStr;
  Keep[115] := @GB004092E0_P5.LockCmpxchg;
  Keep[116] := @GB004095F4_P5.LockMediumBlocks;
  Keep[117] := @GB00835DB4_P5.TXSoundVolume.SetSourcePriority;
  Keep[118] := @GB00406270_P6._FinalizeArray;
  Keep[119] := @GB00406488_P6._CopyRecord;
  Keep[120] := @GB004065A4_P6._CopyArray;
  Keep[121] := @GB00414C68_P6.PosExIC;
  Keep[122] := @GB004C21B8_P6.BGR24ToRGBA32;
  Keep[123] := @GB004C21F4_P6.BGRA32ToRGBA32;
  Keep[124] := @GB007EF830_P6.TOSWAnimatedSprite.SetAnimationIndex;
  Keep[125] := @GB008E50DC_P6.sub_008E50DC;
  Keep[126] := @GB008E50EC_P6.sub_008E50EC;
end.
