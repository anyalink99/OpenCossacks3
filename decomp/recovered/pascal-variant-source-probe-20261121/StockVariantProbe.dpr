library StockVariantProbe;

uses C3StockVariants in 'C3StockVariants.pas';

var
  Entries: array [0..35] of Pointer;

procedure Keep;
begin
  Entries[0] := @C3StockVariants.VarType;
  Entries[1] := @C3StockVariants.VarAsType;
  Entries[2] := @C3StockVariants.VarIsByRef;
  Entries[3] := @C3StockVariants.VarIsEmpty;
  Entries[4] := @C3StockVariants.VarCheckEmpty;
  Entries[5] := @C3StockVariants.VarIsNull;
  Entries[6] := @C3StockVariants.VarIsClear;
  Entries[7] := @C3StockVariants.VarIsCustom;
  Entries[8] := @C3StockVariants.VarIsOrdinal;
  Entries[9] := @C3StockVariants.VarIsFloat;
  Entries[10] := @C3StockVariants.VarIsNumeric;
  Entries[11] := @C3StockVariants.VarIsStr;
  Entries[12] := @C3StockVariants.VarToStr;
  Entries[13] := @C3StockVariants.VarToStrDef;
  Entries[14] := @C3StockVariants.VarToWideStr;
  Entries[15] := @C3StockVariants.VarToWideStrDef;
  Entries[16] := @C3StockVariants.VarToDateTime;
  Entries[17] := @C3StockVariants.VarFromDateTime;
  Entries[18] := @C3StockVariants.VarInRange;
  Entries[19] := @C3StockVariants.VarEnsureRange;
  Entries[20] := @C3StockVariants.VarSameValue;
  Entries[21] := @C3StockVariants.VarCompareValue;
  Entries[22] := @C3StockVariants.VarIsEmptyParam;
  Entries[23] := @C3StockVariants.VarAsError;
  Entries[24] := @C3StockVariants.VarCopyNoInd;
  Entries[25] := @C3StockVariants.VarArrayCreate;
  Entries[26] := @C3StockVariants.VarArrayOf;
  Entries[27] := @C3StockVariants.VarArrayDimCount;
  Entries[28] := @C3StockVariants.VarArrayLowBound;
  Entries[29] := @C3StockVariants.VarArrayHighBound;
  Entries[30] := @C3StockVariants.VarArrayLock;
  Entries[31] := @C3StockVariants.VarArrayUnlock;
  Entries[32] := @C3StockVariants.VarArrayRef;
  Entries[33] := @C3StockVariants.VarTypeAsText;
  Entries[34] := Pointer(C3StockVariants.TCustomVariantType);
  Entries[35] := Pointer(C3StockVariants.TInvokeableVariantType);
end;

exports Keep;

begin
end.
