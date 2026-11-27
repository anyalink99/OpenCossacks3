unit GB007A33B4;
interface
uses GC007A33B4;
type


TRd = class
  function dep_00896BAC(const Name, Def: string): string;
  procedure dep_008978C0(const Name: string; O: TObject; X: Integer);
  function dep_008967B4(const Name: string; Def: Boolean): Boolean;
  function dep_00896B1C(const Name: string; Def: Single): Single;
  function dep_00896A8C(const Name: string; Def: Integer): Integer;
  function dep_00896CD4(const Name: string; const Def: TR16; N: Integer): TR16;
  function dep_008974F4(const Name: string; const Def: TVec3; N: Integer): TVec3;
end;
TObj = class
  procedure dep_00890CD0(const R: TR16);
end;
TX007A33B4 = class
  Pad0: array[0..$18-5] of Byte;
  F18: string; F1C: string; F20: string; F24: TObject; F28: Boolean;
  Pad1: array[0..2] of Byte;
  F2C: string; F30: string; F34: string; F38: TObj; F3C: Single;
  F40: Single; F44: Single; F48: Single; F4C: Single; F50: Boolean;
  Pad2: array[0..2] of Byte;
  F54: Single; F58: Boolean; F59: Boolean; F5A: Boolean; F5B: Boolean; F5C: Boolean; F5D: Boolean;
  Pad3: array[0..1] of Byte;
  F60: Single; F64: Integer; F68: Boolean; F69: Byte;
  Pad4: array[0..1] of Byte;
  F6C: Integer; F70: Integer; F74: Integer; F78: TVec3; F84: Single; F88: TVec3; F94: Integer;
  procedure dep_007A27E0(P: TRd);
  procedure sub_007A33B4(P: TRd);
end;

implementation
function TRd.dep_00896BAC(const Name, Def: string): string; begin end;
procedure TRd.dep_008978C0(const Name: string; O: TObject; X: Integer); begin end;
function TRd.dep_008967B4(const Name: string; Def: Boolean): Boolean; begin Result := False; end;
function TRd.dep_00896B1C(const Name: string; Def: Single): Single; begin Result := 0; end;
function TRd.dep_00896A8C(const Name: string; Def: Integer): Integer; begin Result := 0; end;
function TRd.dep_00896CD4(const Name: string; const Def: TR16; N: Integer): TR16; begin end;
function TRd.dep_008974F4(const Name: string; const Def: TVec3; N: Integer): TVec3; begin end;
procedure TObj.dep_00890CD0(const R: TR16); begin end;
procedure TX007A33B4.dep_007A27E0(P: TRd); begin end;
procedure TX007A33B4.sub_007A33B4(P: TRd);
begin
  dep_007A27E0(P);
  F18 := P.dep_00896BAC('GroupName', '');
  F1C := P.dep_00896BAC('PlayerName', '');
  F20 := P.dep_00896BAC('SMStateName', '');
  P.dep_008978C0('SMVariables', F24, 0);
  F28 := P.dep_008967B4('GREnabled', False);
  F2C := P.dep_00896BAC('GRStateTargetObjectPlayerName', '');
  F30 := P.dep_00896BAC('GRStateTargetObjectGroupName', '');
  F34 := P.dep_00896BAC('GRStateTargetObjectCustomName', '');
  F38.dep_00890CD0(P.dep_00896CD4('GRStateTargetPosition', dep_008F4B04, 4));
  F40 := P.dep_00896B1C('GRMinX', 0);
  F44 := P.dep_00896B1C('GRMinY', 0);
  F48 := P.dep_00896B1C('GROffsetX', 0);
  F4C := P.dep_00896B1C('GROffsetY', 0);
  F50 := P.dep_008967B4('GRRandomOffset', False);
  F54 := P.dep_00896B1C('GRAngle', 0);
  F58 := P.dep_008967B4('GRPermitWidthReflection', False);
  F59 := P.dep_008967B4('GRPermitHeightReflection', False);
  F5B := P.dep_008967B4('GRSmoothPointsEnd', False);
  F5C := P.dep_008967B4('GRSmoothPointsStart', False);
  F5D := P.dep_008967B4('GRUseArrowAngle', False);
  F68 := P.dep_008967B4('GOGNeedDefragmentation', False);
  F69 := P.dep_00896A8C('GOGGridFormat', 0);
  F6C := P.dep_00896A8C('GOGMinCols', 0);
  F70 := P.dep_00896A8C('GOGMaxCols', 0);
  F64 := P.dep_00896A8C('GOGGridCols', 0);
  F3C := P.dep_00896B1C('GRStateTargetAngle', 0);
  F5A := P.dep_008967B4('GRMakeCollectingPoints', False);
  F60 := P.dep_00896B1C('GRStretchFactor', 0);
  F74 := P.dep_00896A8C('GRStretchBrushCols', 0);
  F78 := P.dep_008974F4('GRStretchBrushTrgPos', dep_008F4A98, 3);
  F84 := P.dep_00896B1C('GRStretchBrushTrgAngle', 0);
  F88 := P.dep_008974F4('GRStretchBrushHDir', dep_008F4A98, 3);
  F94 := P.dep_00896A8C('GRStretchBrushTag', 0);
end;
end.
