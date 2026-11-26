unit GB0061DC2C;
interface
type
TRec8 = record A, B: Integer; end;
TP0061DC2C = class(TObject)
  Pad0: array[0..7] of Byte;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(Source: TObject); virtual;
end;
TC00612528 = class(TP0061DC2C)
  FC, F10, F14, F18, F1C, F20, F24, F28, F2C: Integer;
  F30: Byte;
  F34, F38, F3C, F40: Integer;
  F44: TRec8;
  procedure Assign(Source: TObject); override;
end;
implementation
procedure TP0061DC2C.V0; begin end;
procedure TP0061DC2C.V1; begin end;
procedure TP0061DC2C.Assign(Source: TObject); begin end;
procedure TC00612528.Assign(Source: TObject);
begin
  if Source is TC00612528 then begin
    FC := TC00612528(Source).FC;
    F10 := TC00612528(Source).F10;
    F14 := TC00612528(Source).F14;
    F18 := TC00612528(Source).F18;
    F1C := TC00612528(Source).F1C;
    F20 := TC00612528(Source).F20;
    F24 := TC00612528(Source).F24;
    F28 := TC00612528(Source).F28;
    F2C := TC00612528(Source).F2C;
    F30 := TC00612528(Source).F30;
    F34 := TC00612528(Source).F34;
    F38 := TC00612528(Source).F38;
    F3C := TC00612528(Source).F3C;
    F40 := TC00612528(Source).F40;
    F44 := TC00612528(Source).F44;
  end;
  inherited Assign(Source);
end;
end.