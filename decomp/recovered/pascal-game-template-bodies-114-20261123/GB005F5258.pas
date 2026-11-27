unit GB005F5258;
interface
type
TR16 = record A, B, C, D: Integer; end;
TO44 = class(TObject)
  Pad0: array[0..$17] of Byte;
  F1C: Single;
  F20: Single;
end;
TDS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3(I: Integer): AnsiString; virtual;
end;
TDW = class(TObject)
  function dep_0053E4AC(I: Integer): WideString;
end;
TV005F5258 = class(TObject)
  Pad0: array[0..$3F] of Byte;
  F44: TO44;
  Pad1: array[0..$13] of Byte;
  F5C: Integer;
  Pad2: array[0..$47] of Byte;
  FA8: Integer;
  FAC: Integer;
  Pad3: array[0..$23] of Byte;
  FD4: set of 0..31;
  Pad4: array[0..$1B] of Byte;
  FF4: Single;
  FF8: Single;
  Pad5: array[0..$97] of Byte;
  F194: Integer;
  F198: Integer;
  F19C: TR16;
  F1AC: TR16;
  Pad6: array[0..$AB] of Byte;
  F268: Integer;
  F26C: Integer;
  F270: TObject;
  F274: Integer;
  F278: Integer;
  F27C: Integer;
  F280: Integer;
  Pad7: array[0..$B] of Byte;
  F290: Byte;
  Pad8: array[0..$2] of Byte;
  F294: Integer;
  F298: TR16;
  Pad9: array[0..$B] of Byte;
  F2B4: Boolean;
  procedure dep_0086D218(var P);
  function dep_0086914C: Boolean;
  procedure dep_005F5088(var P; A, B: Integer);
  function dep_005F5AE4: Integer;
  procedure dep_005F4E54(var P; R: TR16; X, Y: Single; S: WideString);
  procedure dep_005F4C34(var P; R: TR16; X, Y: Single; S: AnsiString);
  procedure sub_005F5258(var P);
end;
function dep_004A6A5C(X: Single): Integer;
function dep_00867DC4: Integer;
procedure dep_00867F14(var R: TR16);
function dep_00407E64(var D: TR16; const A, B: TR16): Boolean;
procedure dep_00867DCC(const R: TR16; A: Integer; const B: TR16);
procedure dep_00867E84(const R: TR16; A: Integer);
function dep_0043A13C(A, B: Integer): Integer;
implementation
procedure TDS.V0; begin end; procedure TDS.V1; begin end; procedure TDS.V2; begin end;
function TDS.V3(I: Integer): AnsiString; begin end;
function TDW.dep_0053E4AC(I: Integer): WideString; begin end;
procedure TV005F5258.dep_0086D218(var P); begin end;
function TV005F5258.dep_0086914C: Boolean; begin Result := False; end;
procedure TV005F5258.dep_005F5088(var P; A, B: Integer); begin end;
function TV005F5258.dep_005F5AE4: Integer; begin Result := 0; end;
procedure TV005F5258.dep_005F4E54(var P; R: TR16; X, Y: Single; S: WideString); begin end;
procedure TV005F5258.dep_005F4C34(var P; R: TR16; X, Y: Single; S: AnsiString); begin end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function dep_00867DC4: Integer; begin Result := 0; end;
procedure dep_00867F14(var R: TR16); begin end;
function dep_00407E64(var D: TR16; const A, B: TR16): Boolean; begin Result := False; end;
procedure dep_00867DCC(const R: TR16; A: Integer; const B: TR16); begin end;
procedure dep_00867E84(const R: TR16; A: Integer); begin end;
function dep_0043A13C(A, B: Integer): Integer; begin Result := 0; end;
procedure TV005F5258.sub_005F5258(var P);
var X, Y: Integer; Clip: Boolean; R0, R, C: TR16; I, Hi: Integer;
begin
  dep_0086D218(P);
  if (F194 = 0) and (F198 = 0) then Exit;
  if (1 in FD4) and (2 in FD4) and dep_0086914C then R0 := F1AC else R0 := F19C;
  X := 0;
  Y := 0;
  dep_005F5088(P, F268, F280);
  if (F294 >= 0) and (F290 in [2, 3]) then dep_005F5088(P, F26C, F294);
  Clip := (FA8 > 0) and (FAC > 0);
  if Clip then begin
    R.A := dep_004A6A5C(F44.F1C);
    R.B := dep_004A6A5C(F44.F20);
    R.C := dep_004A6A5C(FA8 * FF4 + R.A);
    R.D := dep_004A6A5C(FAC * FF8 + R.B);
    if dep_00867DC4 > 0 then begin
      dep_00867F14(C);
      if not dep_00407E64(R, R, C) then Exit;
    end;
    dep_00867DCC(R, F5C, C);
  end;
  Hi := dep_0043A13C(F278 + F274 - 1, dep_005F5AE4 - 1);
  if F2B4 then begin
    for I := F278 to Hi do begin
      if (I = F294) and (F290 in [1, 3]) then dep_005F4E54(P, F298, X, Y, TDW(F270).dep_0053E4AC(I))
      else dep_005F4E54(P, R0, X, Y, TDW(F270).dep_0053E4AC(I));
      Y := Y - F27C;
    end;
  end else begin
    for I := F278 to Hi do begin
      if (I = F294) and (F290 in [1, 3]) then dep_005F4C34(P, F298, X, Y, TDS(F270).V3(I))
      else dep_005F4C34(P, R0, X, Y, TDS(F270).V3(I));
      Y := Y - F27C;
    end;
  end;
  if Clip then dep_00867E84(C, F5C);
end;
end.
