unit GB005904DC;
interface
type
TPT = record deltaTime, newTime: Double; end;
TT = class(TObject)
  function dep_00872DBC: Single;
end;
TB = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Single;
  F1C: Single;
  F20: Single;
end;
TC0058FB1C = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: Single;
  Pad1: array[0..7] of Byte;
  FB0: Single;
  Pad2: array[0..7] of Byte;
  FBC: TB;
  FC0: TT;
end;
TP44 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TP48 = class(TObject)
  procedure dep_00890C10(X, Y, Z: Single);
end;
TV005904DC = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TP44;
  F48: TP48;
  Pad1: array[0..$58-$4C-1] of Byte;
  F58: TObject;
  Pad2: array[0..$A8-$5C-1] of Byte;
  FA8: Boolean;
  Pad3: array[0..2] of Byte;
  FAC: Single;
  FB0: Single;
  FB4: Single;
  FB8: Single;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14(B: Boolean); virtual;
  procedure dep_005909D4(B: Boolean);
  procedure sub_005904DC(const PT: TPT);
end;
var dep_0058FB1C: TClass;
implementation
function TT.dep_00872DBC: Single; begin Result := 0; end;
procedure TP48.dep_00890C10(X, Y, Z: Single); begin end;
procedure TV005904DC.V0; begin end;
procedure TV005904DC.V1; begin end;
procedure TV005904DC.V2; begin end;
procedure TV005904DC.V3; begin end;
procedure TV005904DC.V4; begin end;
procedure TV005904DC.V5; begin end;
procedure TV005904DC.V6; begin end;
procedure TV005904DC.V7; begin end;
procedure TV005904DC.V8; begin end;
procedure TV005904DC.V9; begin end;
procedure TV005904DC.V10; begin end;
procedure TV005904DC.V11; begin end;
procedure TV005904DC.V12; begin end;
procedure TV005904DC.V13; begin end;
procedure TV005904DC.V14(B: Boolean); begin end;
procedure TV005904DC.dep_005909D4(B: Boolean); begin end;
procedure TV005904DC.sub_005904DC(const PT: TPT);
begin
  if FA8 and (F58 is TC0058FB1C) then begin
    with TC0058FB1C(F58) do
      if (FC0 <> nil) and (FBC <> nil) then begin
        F44.F1C := F44.F1C + FC0.dep_00872DBC * (FBC.F18 * PT.deltaTime) * FB8 * TC0058FB1C(F58).FB0;
        with TC0058FB1C(F58) do
          F44.F24 := F44.F24 + FC0.dep_00872DBC * (FBC.F20 * PT.deltaTime) * FB8 * TC0058FB1C(F58).FB0;
      end;
    if Sqr(F44.F1C) + Sqr(F44.F24) > Sqr(Sqrt(2) * TC0058FB1C(F58).FA4) * 1.1 then begin
      V14(False);
      dep_005909D4(False);
    end else begin
      F44.F20 := FAC;
      F48.dep_00890C10(F44.F1C, F44.F20 + FB0, F44.F24);
    end;
  end;
end;
end.
