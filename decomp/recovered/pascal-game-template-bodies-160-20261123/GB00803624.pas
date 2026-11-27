unit GB00803624;
{$G+}
interface
uses GC00803624;
type
TBuf16 = array[0..15] of Byte;
TRd = class(TObject)
  function dep_0042A020: Integer;
  function dep_0042AD70: AnsiString;
  function dep_00429E48: Extended;
  function dep_0042955C: Boolean;
  procedure dep_004294D4(var Buf; Count: Integer);
end;
TSub = class(TObject)
  procedure dep_008909D0(R: TRd);
end;
TA = class(TObject)
  procedure dep_004EF2C0(const S: AnsiString);
end;
TF14 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TSub;
  F48: TSub;
  F4C: TSub;
  Pad1: array[0..79] of Byte;
  FA0: TA;
  Pad2: array[0..56152] of Byte;
  FDBFD: Boolean;
  FDBFE: Boolean;
  FDBFF: Boolean;
  FDC00: Boolean;
  FDC01: Boolean;
  Pad3: array[0..1] of Byte;
  FDC04: TBuf16;
  FDC14: Boolean;
  FDC15: Boolean;
  FDC16: Boolean;
  Pad4: array[0..0] of Byte;
  FDC18: AnsiString;
  FDC1C: Integer;
  FDC20: Integer;
  FDC24: Integer;
  procedure dep_0080311C(V: Integer);
  procedure dep_008030FC(V: Single);
  procedure dep_008030EC(V: Single);
  procedure dep_008030D4(V: Single);
  procedure dep_008030E4(V: Boolean);
  procedure dep_0080310C(V: Single);
  procedure dep_0080309C(V: Integer);
  procedure dep_00803138(V: Single);
  procedure dep_00803148(V: Boolean);
end;
TBase = class(TObject)
  procedure ReadState(R: TRd); virtual;
end;
TV00803624 = class(TBase)
  Pad0: array[0..11] of Byte;
  F10: TObject;
  F14: TF14;
  function dep_004CC5C8: Pointer;
  procedure dep_008038A8(P: TObject);
  procedure ReadState(R: TRd); override;
end;
implementation
function TRd.dep_0042A020: Integer; begin Result := 0; end;
function TRd.dep_0042AD70: AnsiString; begin Result := ''; end;
function TRd.dep_00429E48: Extended; begin Result := 0; end;
function TRd.dep_0042955C: Boolean; begin Result := False; end;
procedure TRd.dep_004294D4(var Buf; Count: Integer); begin end;
procedure TSub.dep_008909D0(R: TRd); begin end;
procedure TA.dep_004EF2C0(const S: AnsiString); begin end;
procedure TF14.dep_0080311C(V: Integer); begin end;
procedure TF14.dep_008030FC(V: Single); begin end;
procedure TF14.dep_008030EC(V: Single); begin end;
procedure TF14.dep_008030D4(V: Single); begin end;
procedure TF14.dep_008030E4(V: Boolean); begin end;
procedure TF14.dep_0080310C(V: Single); begin end;
procedure TF14.dep_0080309C(V: Integer); begin end;
procedure TF14.dep_00803138(V: Single); begin end;
procedure TF14.dep_00803148(V: Boolean); begin end;
procedure TBase.ReadState(R: TRd); begin end;
function TV00803624.dep_004CC5C8: Pointer; begin Result := nil; end;
procedure TV00803624.dep_008038A8(P: TObject); begin end;
procedure TV00803624.ReadState(R: TRd);
var O: TOb; S1: AnsiString;
begin
  inherited ReadState(R);
  R.dep_0042A020;
  S1 := R.dep_0042AD70;
  if (S1 <> '') and (dep_004CC5C8 <> nil) and (dep_008F4D4C <> nil) then
  begin
    O := dep_008F4D4C.dep_0076046C(S1);
    if (O <> nil) and (O.F10 <> nil) and (O.F10 <> F10) and (O.dep_0075F3C0 = 6) then
      dep_008038A8(O.F10);
  end;
  F14.dep_0080311C(R.dep_0042A020);
  F14.dep_008030FC(R.dep_00429E48);
  F14.dep_008030EC(R.dep_00429E48);
  F14.dep_008030D4(R.dep_00429E48);
  F14.dep_008030E4(R.dep_0042955C);
  F14.dep_0080310C(R.dep_00429E48);
  F14.dep_0080309C(R.dep_0042A020);
  F14.dep_00803138(R.dep_00429E48);
  F14.dep_00803148(R.dep_0042955C);
  F14.FDBFD := R.dep_0042955C;
  F14.FDBFE := R.dep_0042955C;
  F14.FA0.dep_004EF2C0(R.dep_0042AD70);
  F14.F44.dep_008909D0(R);
  F14.F48.dep_008909D0(R);
  F14.F4C.dep_008909D0(R);
  F14.FDBFF := R.dep_0042955C;
  F14.FDC00 := R.dep_0042955C;
  F14.FDC01 := R.dep_0042955C;
  R.dep_004294D4(F14.FDC04, 16);
  F14.FDC14 := R.dep_0042955C;
  F14.FDC15 := R.dep_0042955C;
  F14.FDC16 := R.dep_0042955C;
  F14.FDC18 := R.dep_0042AD70;
  F14.FDC1C := R.dep_0042A020;
  F14.FDC20 := R.dep_0042A020;
  F14.FDC24 := R.dep_0042A020;
end;
end.
