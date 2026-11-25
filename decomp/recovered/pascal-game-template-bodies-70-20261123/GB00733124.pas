unit GB00733124;
interface
type
TW1 = class(TObject)
  procedure dep_005B4620(var B: Byte; N: Integer);
  procedure dep_005B4760(B: Byte);
  procedure dep_005B468C(F: Single);
end;
TW0 = class(TObject)
  Pad0: array[0..131] of Byte;
  F88: Single;
  F8C: Single;
  F90: Single;
  F94: Single;
  F98: Byte;
  Pad1: array[0..194] of Byte;
  F15C: Boolean;
end;
TV00733124 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Byte;
  Pad1: array[0..202] of Byte;
  FE8: Byte;
  Pad2: array[0..6] of Byte;
  FF0: Byte;
  FF1: Byte;
  Pad3: array[0..1] of Byte;
  FF4: TW1;
  Pad4: array[0..55] of Byte;
  F130: Boolean;
  F131: Boolean;
  procedure dep_007341A4(A: TW1; P: TW0);
  function sub_00733124(P: TW0): Boolean;
end;
procedure dep_008CE250(B: Boolean; const S: AnsiString);
implementation
procedure dep_008CE250(B: Boolean; const S: AnsiString);
begin end;
procedure TW1.dep_005B4620(var B: Byte; N: Integer);
begin end;
procedure TW1.dep_005B4760(B: Byte);
begin end;
procedure TW1.dep_005B468C(F: Single);
begin end;
procedure TV00733124.dep_007341A4(A: TW1; P: TW0);
begin end;
function TV00733124.sub_00733124(P: TW0): Boolean;
var B: Byte; K: Byte;
begin
  Result := True;
  K := FF1;
  if (K <> 0) and F130 and F131 then begin
    if K = 1 then Result := FF0 = 1
    else begin
      if K = 3 then begin
        if FE8 <> 3 then begin
          Result := True;
          Exit;
        end;
        if not (F1C in [2..3]) then
          if FF0 = 0 then Result := False
          else begin
            Result := True;
            Exit;
          end;
      end else
        dep_008CE250(K = 2, '');
      B := 1;
      FF4.dep_005B4620(B, 1);
      dep_007341A4(FF4, P);
      FF4.dep_005B4760(P.F98);
      FF4.dep_005B468C(P.F88);
      FF4.dep_005B468C(P.F8C);
      FF4.dep_005B468C(P.F90);
      FF4.dep_005B468C(P.F94);
      P.F15C := False;
    end;
  end;
end;
end.
