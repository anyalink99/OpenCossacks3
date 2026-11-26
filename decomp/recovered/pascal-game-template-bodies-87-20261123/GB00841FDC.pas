unit GB00841FDC;
//keep ["TC008384D0"]
interface
type
TC008384D0 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  Pad1: array[0..2] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
end;
TXScaleProperty = class(TObject)
  Pad0: array[0..$9-5] of Byte;
  F9: Boolean;
  Pad1: array[0..$C-$A-1] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  Pad2: array[0..2] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  function sub_00841FDC(Source: TObject): Boolean;
end;
implementation
function TXScaleProperty.sub_00841FDC(Source: TObject): Boolean;
begin
  if not F9 and (Source <> Self) and (Source is TC008384D0) then begin
    with TC008384D0(Source) do begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14 := F14;
      Self.F18 := F18;
      Self.F1C := F1C;
      Self.F20 := F20;
      Self.F24 := F24;
    end;
    Result := True;
  end else Result := False;
end;
end.