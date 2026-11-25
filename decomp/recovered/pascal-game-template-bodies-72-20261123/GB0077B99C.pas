unit GB0077B99C;
{$G+}
interface
uses GC0077B99C;
type
TW1C = class(TObject)
  procedure dep_004E9A90(const R: TR0077B99C);
end;
TPers = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TW1C;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(Source: TPers); virtual;
end;
TInfo = class(TObject)
  Pad0: array[0..$23-5] of Byte;
  F23: Byte;
  Pad1: array[0..$28-$24-1] of Byte;
  F28: Byte;
  Pad2: array[0..$58-$29-1] of Byte;
  F58: Byte;
  procedure dep_004EC240(B: Byte);
  procedure dep_004EC220(B: Byte);
  procedure dep_004EC104(B: Byte);
  procedure dep_004EC0F4(B: Byte);
  procedure dep_004EC06C(B: Byte);
  procedure dep_004EC124(B: Byte);
  procedure dep_004EC114(B: Byte);
end;
TMat = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TPers;
  function dep_004EF158: TInfo;
  function dep_004EF108: TPers;
end;
TItem = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TMat;
end;
TList34 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_004F0BE4(I: Integer): TItem;
end;
TWAC = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TList34;
end;
TWCC = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: TWAC;
end;
TR8 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
end;
TWD0 = class(TObject)
  function dep_0082E3E4: TR8;
end;
TW114 = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: TWCC;
  FD0: TWD0;
end;
TV0077B99C = class(TObject)
  Pad0: array[0..$114-5] of Byte;
  F114: TW114;
  procedure Setup(M: TMat);
end;
implementation
procedure TW1C.dep_004E9A90(const R: TR0077B99C); begin end;
procedure TPers.V0; begin end;
procedure TPers.V1; begin end;
procedure TPers.Assign(Source: TPers); begin end;
procedure TInfo.dep_004EC240(B: Byte); begin end;
procedure TInfo.dep_004EC220(B: Byte); begin end;
procedure TInfo.dep_004EC104(B: Byte); begin end;
procedure TInfo.dep_004EC0F4(B: Byte); begin end;
procedure TInfo.dep_004EC06C(B: Byte); begin end;
procedure TInfo.dep_004EC124(B: Byte); begin end;
procedure TInfo.dep_004EC114(B: Byte); begin end;
function TMat.dep_004EF158: TInfo; begin Result := nil; end;
function TMat.dep_004EF108: TPers; begin Result := nil; end;
function TList34.dep_00425DDC: Integer; begin Result := 0; end;
function TList34.dep_004F0BE4(I: Integer): TItem; begin Result := nil; end;
function TWD0.dep_0082E3E4: TR8; begin Result := nil; end;
procedure TV0077B99C.Setup(M: TMat);
var Tex: TMat; Idx: Integer;
begin
  Tex := nil;
  Idx := 1;
  if (F114.FD0 <> nil) and (F114.FD0.dep_0082E3E4 <> nil) then
    Idx := F114.FD0.dep_0082E3E4.F8;
  if (F114.FCC.FAC <> nil) and (Idx < F114.FCC.FAC.F34.dep_00425DDC) then
    Tex := F114.FCC.FAC.F34.dep_004F0BE4(Idx).F18 ;
  if Tex <> nil then begin
    M.dep_004EF158.dep_004EC240(Tex.dep_004EF158.F58);
    M.dep_004EF158.dep_004EC220(1);
    M.dep_004EF158.dep_004EC104(5);
    M.dep_004EF158.dep_004EC0F4(1);
    M.dep_004EF158.dep_004EC06C(Tex.dep_004EF158.F28);
    M.dep_004EF158.dep_004EC124(Tex.dep_004EF158.F23);
    M.F18.Assign(Tex.F18);
    M.dep_004EF108.Assign(Tex.dep_004EF108);
    M.F18.F1C.dep_004E9A90(dep_008F590C);
    M.dep_004EF108.F1C.dep_004E9A90(dep_008F590C);
  end else begin
    M.dep_004EF158.dep_004EC124(0);
    M.dep_004EF158.dep_004EC114(1);
    M.dep_004EF158.dep_004EC220(1);
    M.dep_004EF158.dep_004EC104(5);
    M.dep_004EF158.dep_004EC0F4(1);
    M.F18.F1C.dep_004E9A90(dep_008F590C);
    M.dep_004EF108.F1C.dep_004E9A90(dep_008F590C);
  end;
end;
end.
