unit GB007CE9C0;
{$G+}
interface
uses GC007CE9C0;
type
TR = class(TObject)
  Pad0: array[0..$2B] of Byte;
  F30: Integer;
end;
TQ = class(TObject)
  Pad0: array[0..$4F] of Byte;
  F54: TR;
end;
TP = class(TObject)
  Pad0: array[0..$17F] of Byte;
  F184: Integer;
  F188: Boolean;
  Pad1: array[0..2] of Byte;
  F18C: Single;
  F190: Single;
  F194: Single;
  F198: Single;
  F19C: Single;
  F1A0: Single;
end;
TV = class(TObject)
  Pad0: array[0..$93] of Byte;
  F98: TQ;
  Pad1: array[0..3] of Byte;
  FA0: Boolean;
  Pad2: array[0..$DE] of Byte;
  F180: TR;
  function dep_007C76A8: TP;
  function dep_007CCF9C: TObject;
  function sub_007CE9C0: TR;
end;
procedure dep_00826EB8;
procedure dep_008275DC;
function dep_00545E7C(Self: TObject; A: TP; B: TObject; S1, S2, S3, S4: Single; H: TH; Proc: Pointer): TR;
implementation
procedure dep_00826EB8; begin end;
procedure dep_008275DC; begin end;
function dep_00545E7C(Self: TObject; A: TP; B: TObject; S1, S2, S3, S4: Single; H: TH; Proc: Pointer): TR; begin Result := nil; end;
function TV.dep_007C76A8: TP; begin Result := nil; end;
function TV.dep_007CCF9C: TObject; begin Result := nil; end;
function TV.sub_007CE9C0: TR;
begin
  if FA0 then begin
    if dep_007C76A8.F188 then begin
      F98.F54 := dep_00545E7C(dep_008FA508.dep_00710238.F1A0, dep_007C76A8, dep_007CCF9C, dep_007C76A8.F18C, dep_007C76A8.F194,
        dep_007C76A8.F19C, dep_007C76A8.F1A0, dep_008FA508.dep_00710238, @dep_00826EB8);
      F98.F54.F30 := dep_007C76A8.F184;
    end else
      F98.F54 := nil;
    Result := F98.F54;
  end else begin
    if dep_007C76A8.F188 then begin
      F180 := dep_00545E7C(dep_008FA508.dep_00710238.F1AC, dep_007C76A8, dep_007CCF9C, dep_007C76A8.F18C, dep_007C76A8.F194,
        dep_007C76A8.F19C, dep_007C76A8.F1A0, dep_008FA508.dep_00710238, @dep_008275DC);
      F180.F30 := dep_007C76A8.F184;
    end else
      F180 := nil;
    Result := F180;
  end;
end;
end.
