unit GB00569EB0;
interface
type
TOwn = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TObject;
  Pad1: array[0..$F0-$9C-1] of Byte;
  FF0: Integer;
  Pad2: array[0..$124-$F4-1] of Byte;
  F124, F128, F12C: Integer;
end;
TV00569EB0 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TOwn;
  Pad1: array[0..$AC-$A4-1] of Byte;
  FAC, FB0, FB4, FB8, FBC, FC0, FC4, FC8, FCC: Integer;
  Pad2: array[0..$128-$D0-1] of Byte;
  F128: Boolean;
  procedure Update;
end;
function dep_004A6E54(AValue, AMin, AMax: Integer): Integer;
implementation
function dep_004A6E54(AValue, AMin, AMax: Integer): Integer; begin Result := 0; end;
procedure TV00569EB0.Update;
var A, B, D: Integer;
begin
  with FA0 do
    if F98 = Self then begin
      Self.FBC := F124;
      Self.FB4 := FF0;
    end;
  if (FBC = -1) and (FAC <> FB0) then begin
    if FC0 < 1 then begin
      FBC := FB4;
      FC8 := FB4;
      FCC := FB0;
    end else begin
      D := FB0 - FAC;
      if D < FC0 then A := D else A := FC0;
      if (A < FC4) or (FC4 < 0) then B := A else B := FC4;
      FCC := dep_004A6E54(FB4 + A, FB4, FB0);
      D := FCC - FB4;
      if D < B then begin
        if not F128 and (D <= B * 0.5) then
          FBC := FAC
        else
          FBC := FB4 - (B - D);
        FC8 := FBC;
        FCC := B + FBC;
      end else begin
        FBC := FB4;
        FC8 := FB4;
      end;
    end;
    if FA0.F98 = Self then begin
      FA0.F124 := FBC;
      FA0.F128 := FC8;
      FA0.F12C := FCC;
    end;
  end;
end;
end.
