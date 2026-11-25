unit GB00733230;
interface
type
TS = class(TObject)
  procedure dep_005B4620(const Buf; Count: Integer);
  procedure dep_005B46E0(A, B, C: Single);
  procedure dep_005B468C(A: Single);
  procedure dep_005B4838(B: Byte);
end;
{$A1}
T4C = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: Single;
  Pad1: array[0..$24-$20-1] of Byte;
  F24: Single;
end;
TCC = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: Byte;
end;
TA = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: T4C;
  Pad1: array[0..$4C-$48-1] of Byte;
  F4C: T4C;
  Pad2: array[0..$AC-$50-1] of Byte;
  FAC: Pointer;
  Pad3: array[0..$CC-$B0-1] of Byte;
  FCC: TCC;
end;
TX = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: Byte;
  Pad1: array[0..$E8-$1D-1] of Byte;
  FE8: Byte;
  Pad2: array[0..$F0-$E9-1] of Byte;
  FF0: Byte;
  FF1: Byte;
  Pad3: array[0..$F4-$F2-1] of Byte;
  FF4: TS;
  Pad4: array[0..$130-$F8-1] of Byte;
  F130: Boolean;
  F131: Boolean;
  Pad5: array[0..$13C-$132-1] of Byte;
  F13C: Integer;
  F140: Single;
  F144: Single;
  procedure dep_00734134(S: TS; A: TA);
  function sub_00733230(A: TA): Boolean;
end;
{$A8}
procedure dep_008CE250(B: Boolean; const S: AnsiString);
function dep_0050DBF0(X, Y: Single): Single;
implementation
procedure TS.dep_005B4620(const Buf; Count: Integer); begin end;
procedure TS.dep_005B46E0(A, B, C: Single); begin end;
procedure TS.dep_005B468C(A: Single); begin end;
procedure TS.dep_005B4838(B: Byte); begin end;
procedure TX.dep_00734134(S: TS; A: TA); begin end;
procedure dep_008CE250(B: Boolean; const S: AnsiString); begin end;
function dep_0050DBF0(X, Y: Single): Single; begin end;
function TX.sub_00733230(A: TA): Boolean;
var S: Single; B: Byte;
begin
  Result := True;
  if A.FAC <> nil then if (FF1 <> 0) and F130 and F131 then
  begin
    if FF1 = 1 then
    begin
      Result := FF0 = 1;
      Exit;
    end
    else if FF1 = 3 then
    begin
      if FE8 <> 3 then
      begin
        Result := True;
        Exit;
      end;
      if not (F1C in [2, 3]) then
      begin
        Result := FF0 = 1;
        Exit;
      end;
    end
    else dep_008CE250(FF1 = 2, '');
    B := 7;
    FF4.dep_005B4620(B, 1);
    dep_00734134(FF4, A);
    S := dep_0050DBF0(A.F4C.F1C, A.F4C.F24);
    if F13C > 0 then FF4.dep_005B46E0(S, F140, F144)
    else FF4.dep_005B468C(S);
    FF4.dep_005B4838(A.FCC.F44);
    if F13C > 0 then
    begin
      FF4.dep_005B46E0(A.F44.F1C, F140, F144);
      FF4.dep_005B46E0(A.F44.F24, F140, F144);
    end
    else
    begin
      FF4.dep_005B468C(A.F44.F1C);
      FF4.dep_005B468C(A.F44.F24);
    end;
  end;
end;
end.
