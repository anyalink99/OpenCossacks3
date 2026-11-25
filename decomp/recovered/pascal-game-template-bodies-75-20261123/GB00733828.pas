unit GB00733828;
interface
type
TR8 = record A, B, C: Single; end;
TB = class;
TQ = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: Integer;
end;
T38 = class(TObject)
  function dep_00890D28: TR8;
end;
T44 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Single;
  Pad1: array[0..3] of Byte;
  F24: Single;
end;
TB = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TB;
  F38: T38;
  Pad1: array[0..7] of Byte;
  F44: T44;
  Pad2: array[0..139] of Byte;
  FD4: Single;
  function dep_007B049C: TQ;
end;
TC007C3160 = class(TB) end;
TC007AF5E8 = class(TB) end;
TC00789980 = class(TB) end;
TP = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TB;
end;
TS = class(TObject)
  procedure dep_005B4544(X: TObject);
  procedure dep_005B4620(const Buf; N: Integer);
  procedure dep_005B4788(X: Integer);
  procedure dep_005B46AC(const V: TR8; A, B: Single);
  procedure dep_005B46E0(A, B, C: Single);
  procedure dep_005B46A0(const V: TR8);
  procedure dep_005B468C(A: Single);
end;
T70 = class(TObject)
  function dep_00710248: TB;
end;
TX = class(TObject)
  Pad0: array[0..107] of Byte;
  F70: T70;
  Pad1: array[0..115] of Byte;
  FE8: Byte;
  Pad2: array[0..7] of Byte;
  FF1: Byte;
  Pad3: array[0..37] of Byte;
  F118: TS;
  F11C: TP;
  F120: TB;
  F124: Byte;
  Pad4: array[0..10] of Byte;
  F130: Boolean;
  Pad5: array[0..10] of Byte;
  F13C: Integer;
  F140: Single;
  F144: Single;
  procedure dep_007341A4(S: TS; X: TObject);
  procedure dep_00734134(S: TS; X: TObject);
  procedure dep_00734178(S: TS; X: TObject);
  function sub_00733828(P: TP): Boolean;
end;
procedure dep_008CE250(A: Integer; const S: AnsiString);
function dep_005B3D08: TS;
implementation
function T38.dep_00890D28: TR8; begin Result.A := 0; end;
function TB.dep_007B049C: TQ; begin Result := nil; end;
procedure TS.dep_005B4544(X: TObject); begin end;
procedure TS.dep_005B4620(const Buf; N: Integer); begin end;
procedure TS.dep_005B4788(X: Integer); begin end;
procedure TS.dep_005B46AC(const V: TR8; A, B: Single); begin end;
procedure TS.dep_005B46E0(A, B, C: Single); begin end;
procedure TS.dep_005B46A0(const V: TR8); begin end;
procedure TS.dep_005B468C(A: Single); begin end;
function T70.dep_00710248: TB; begin Result := nil; end;
procedure TX.dep_007341A4(S: TS; X: TObject); begin end;
procedure TX.dep_00734134(S: TS; X: TObject); begin end;
procedure TX.dep_00734178(S: TS; X: TObject); begin end;
procedure dep_008CE250(A: Integer; const S: AnsiString); begin end;
function dep_005B3D08: TS; begin Result := nil; end;
function TX.sub_00733828(P: TP): Boolean;
var K, X: Byte; O, B: TB; Q: TQ; Z: TB;
begin
  Result := False;
  if F118 <> nil then
    dep_008CE250(0, 'TXRecordManager.BeginSynch in progress')
  else if (P <> nil) and (P.F10 <> nil) and not (FF1 in [0..1]) and F130 and ((FF1 <> 3) or (FE8 = 3)) then begin
    Result := True;
    O := P.F10;
    if O is TC007C3160 then K := 2
    else if O is TC007AF5E8 then K := 1
    else if O is TC00789980 then K := 3
    else if O = F70.dep_00710248 then K := 4
    else K := 0;
    if K <> 0 then begin
      F118 := dep_005B3D08;
      F118.dep_005B4544(nil);
      F124 := K;
      F11C := P;
      F120 := P.F10;
      X := 8;
      F118.dep_005B4620(X, 1);
      F118.dep_005B4620(F124, 1);
      case F124 of
        1: begin
          B := F120;
          Q := B.dep_007B049C;
          dep_007341A4(F118, B);
          F118.dep_005B4788(Q.F4C);
          Z := B.F34;
          if Z is TC007AF5E8 then begin
            K := 1;
            F118.dep_005B4620(K, 1);
            dep_007341A4(F118, B.F34);
          end else if Z is TC007C3160 then begin
            K := 2;
            F118.dep_005B4620(K, 1);
            dep_00734134(F118, B.F34);
          end else begin
            K := 0;
            F118.dep_005B4620(K, 1);
          end;
          if F13C > 0 then begin
            F118.dep_005B46AC(B.F38.dep_00890D28, F140, F144);
            F118.dep_005B46E0(B.FD4, F140, F144);
          end else begin
            F118.dep_005B46A0(B.F38.dep_00890D28);
            F118.dep_005B468C(B.FD4);
          end;
        end;
        2: begin
          B := F120;
          dep_00734134(F118, B);
          F118.dep_005B46E0(B.F44.F1C, F140, F144);
          F118.dep_005B46E0(B.F44.F24, F140, F144);
        end;
        3: dep_00734178(F118, F120);
      end;
      Result := True;
    end else begin
      F120 := nil;
      F11C := nil;
      F124 := 0;
    end;
  end;
end;
end.
