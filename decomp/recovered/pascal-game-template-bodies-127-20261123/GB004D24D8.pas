unit GB004D24D8;
//K TC004233A8
interface
type
TRect4 = record L, T, R, B: Single; end;
TR20 = record D: array[0..19] of Byte; end;
TEvt = procedure(Sender: TObject) of object;
TC004233A8 = class(TObject)
end;
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  function dep_004C00DC: Boolean;
  procedure dep_004C0464;
  procedure dep_004C04C8;
end;
TF = class(TObject)
  function dep_004F20C4(V: Single): TRect4;
end;
TX = class;
TQ = class(TObject)
  procedure dep_004CFDCC(X: TX);
end;
TM = class(TObject)
  Pad0: array[0..$5C-$4-1] of Byte;
  F5C: TQ;
end;
TX = class(TObject)
  F4: TObject;
  Pad0: array[0..$1C-$8-1] of Byte;
  F1C: Boolean;
  Pad1: array[0..$20-$1D-1] of Byte;
  F20: TV;
  Pad2: array[0..$100-$24-1] of Byte;
  F100: TR20;
  F114: TF;
  F118: Single;
  Pad3: array[0..$124-$11C-1] of Byte;
  F124: Byte;
  Pad4: array[0..$128-$125-1] of Byte;
  F128: Integer;
  Pad5: array[0..$13C-$12C-1] of Byte;
  F13C: TM;
  F140: Integer;
  F144: Single;
  F148: Int64;
  F150: Single;
  Pad6: array[0..$188-$154-1] of Byte;
  F188: TEvt;
  Pad7: array[0..$1A0-$190-1] of Byte;
  F1A0: Byte;
  procedure dep_004D13D4;
  procedure dep_004D1FBC;
  procedure dep_004D2140(const A: TR20; B: Integer; C: Byte; D: Integer);
  procedure sub_004D24D8(P: Integer);
end;
var dep_00902E8C: Integer; dep_00902E90: Integer;
var Freq: Int64 absolute dep_00902E8C;
procedure dep_00891630(var T: Int64);
procedure dep_004CA154;
procedure dep_004B03B8;
procedure dep_004B0304;
procedure dep_004AFB24(A, B, C, D: Single); stdcall;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
function TV.dep_004C00DC: Boolean; begin Result := False; end;
procedure TV.dep_004C0464; begin end;
procedure TV.dep_004C04C8; begin end;
function TF.dep_004F20C4(V: Single): TRect4; begin Result.L := 0; end;
procedure TQ.dep_004CFDCC(X: TX); begin end;
procedure TX.dep_004D13D4; begin end;
procedure TX.dep_004D1FBC; begin end;
procedure TX.dep_004D2140(const A: TR20; B: Integer; C: Byte; D: Integer); begin end;
procedure dep_00891630(var T: Int64); begin end;
procedure dep_004CA154; begin end;
procedure dep_004B03B8; begin end;
procedure dep_004B0304; begin end;
procedure dep_004AFB24(A, B, C, D: Single); stdcall; begin end;
procedure TX.sub_004D24D8(P: Integer);
var
  SA: Pointer absolute Self;
  T2, T1: Int64;
  R: TRect4;
begin
  if not F1C and (F20 <> nil) and not F20.dep_004C00DC and (F13C <> nil) and (F13C.F5C <> nil) then begin
    R := F114.dep_004F20C4(F118);
    dep_00891630(T1);
    if (F13C <> nil) and (F13C.F5C <> nil) then begin
      dep_004CA154;
      F13C.F5C.dep_004CFDCC(Self);
    end;
    F1C := True;
    try
      F20.dep_004C0464;
      try
        if F140 = 0 then
          dep_00891630(F148);
        F128 := $60;
        dep_004B03B8;
        dep_004D13D4;
        dep_004AFB24(R.L, R.T, R.R, R.B);
        dep_004D1FBC;
        dep_004B0304;
        dep_004D2140(F100, F128, F1A0, P);
        dep_004B0304;
        if F124 and 1 = 0 then F20.V11;
        Inc(F140);
        dep_00891630(T2);
        F150 := (T2 - T1) / Freq;
        Dec(T2, F148);
        if T2 > 0 then F144 := (F140 * Freq) / T2;
        dep_004B0304;
      finally
        F20.dep_004C04C8;
      end;
      if Assigned(F188) and (F4 is TC004233A8) then F188(Self);
    finally
      F1C := False;
    end;
  end;
end;
initialization
  dep_00902E90 := 0;
end.
