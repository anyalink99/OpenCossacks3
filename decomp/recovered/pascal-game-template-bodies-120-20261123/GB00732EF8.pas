unit GB00732EF8;
interface
type
TRec = record A, B, C: Single; end;
TF = class(TObject)
  Pad0: array[4..$2B] of Byte;
  F2C: Integer;
end;
TE = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: TF;
end;
TD = class(TObject)
  F4: Integer;
  F8: Word;
  Pad0: Word;
  FC: Word;
  Pad1: array[$E..$1B] of Byte;
  F1C: TE;
end;
TC = class(TObject)
  Pad0: array[4..$163] of Byte;
  F164: TD;
end;
TItem = class(TObject)
  Pad0: array[4..$CB] of Byte;
  FCC: TC;
end;
TP = class(TObject)
  Pad0: array[4..$E3] of Byte;
  FE4: Word;
  Pad1: Word;
  FE8: TRec;
  FF4: Single;
  Pad2: array[$F8..$103] of Byte;
  F104: Boolean;
  Pad3: array[$105..$19F] of Byte;
  F1A0: Boolean;
  function dep_007B1F4C: Integer;
  function dep_007B1D58(I: Integer): TItem;
end;
TW = class(TObject)
  procedure dep_005B4620(const Buf; Len: Integer);
  procedure dep_005B46E0(A, B, C: Single);
  procedure dep_005B46AC(const R: TRec; A, B: Single);
  procedure dep_005B468C(A: Single);
  procedure dep_005B46A0(const R: TRec);
  procedure dep_005B479C(W: Word);
  procedure dep_005B4760(B: Boolean);
  procedure dep_005B47F4(I: Integer);
end;
TX = class(TObject)
  Pad0: array[4..$1B] of Byte;
  F1C: Byte;
  Pad1: array[$1D..$E7] of Byte;
  FE8: Byte;
  Pad2: array[$E9..$EF] of Byte;
  FF0, FF1: Byte;
  Pad3: Word;
  FF4: TW;
  Pad4: array[$F8..$12F] of Byte;
  F130, F131: Boolean;
  Pad5: array[$132..$13B] of Byte;
  F13C: Integer;
  F140, F144: Single;
  procedure dep_007341A4(W: TW; P: TP);
  function sub_00732EF8(P: TP): Boolean;
end;
procedure dep_008CE250(B: Boolean; P: Pointer);
implementation
function TP.dep_007B1F4C: Integer; begin Result := 0; end;
function TP.dep_007B1D58(I: Integer): TItem; begin Result := nil; end;
procedure TW.dep_005B4620(const Buf; Len: Integer); begin end;
procedure TW.dep_005B46E0(A, B, C: Single); begin end;
procedure TW.dep_005B46AC(const R: TRec; A, B: Single); begin end;
procedure TW.dep_005B468C(A: Single); begin end;
procedure TW.dep_005B46A0(const R: TRec); begin end;
procedure TW.dep_005B479C(W: Word); begin end;
procedure TW.dep_005B4760(B: Boolean); begin end;
procedure TW.dep_005B47F4(I: Integer); begin end;
procedure TX.dep_007341A4(W: TW; P: TP); begin end;
procedure dep_008CE250(B: Boolean; P: Pointer); begin end;
function TX.sub_00732EF8(P: TP): Boolean;
var B: Byte; I: Integer;
begin
  Result := True;
  if (FF1 <> 0) and F130 and F131 then
  begin
    if FF1 = 1 then
    begin
      Result := FF0 = 1;
      Exit;
    end;
    if FF1 = 3 then
    begin
      if FE8 <> 3 then
      begin
        Result := True;
        Exit;
      end;
      if not (F1C in [2..3]) then
      begin
        Result := False;
        if FF0 <> 0 then Exit;
      end;
    end
    else
      dep_008CE250(FF1 = 2, nil);
    B := 6;
    FF4.dep_005B4620(B, 1);
    dep_007341A4(FF4, P);
    if F13C > 0 then
    begin
      FF4.dep_005B46E0(P.FF4, F140, F144);
      FF4.dep_005B46AC(P.FE8, F140, F144);
    end
    else
    begin
      FF4.dep_005B468C(P.FF4);
      FF4.dep_005B46A0(P.FE8);
    end;
    FF4.dep_005B479C(P.FE4);
    FF4.dep_005B4760(P.F104);
    FF4.dep_005B4760(P.F1A0);
    if P.F1A0 then
    begin
      FF4.dep_005B479C(P.dep_007B1F4C);
      for I := 0 to P.dep_007B1F4C - 1 do
        if P.dep_007B1D58(I).FCC.F164 = nil then
          FF4.dep_005B47F4(0)
        else
        begin
          FF4.dep_005B47F4(P.dep_007B1D58(I).FCC.F164.F1C.F10.F2C);
          FF4.dep_005B479C(P.dep_007B1D58(I).FCC.F164.F8);
          FF4.dep_005B479C(P.dep_007B1D58(I).FCC.F164.FC);
        end;
    end;
  end;
end;
end.
