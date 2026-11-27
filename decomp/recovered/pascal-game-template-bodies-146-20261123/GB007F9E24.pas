unit GB007F9E24;
interface
type
TQB = class(TObject)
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
  procedure V12(P: TObject); virtual;
  procedure V13; virtual;
  procedure V14(B: Boolean); virtual;
end;
TQ = class(TQB)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad1: array[0..$F4-$65-1] of Byte;
  FF4: Single;
  FF8: Single;
  Pad2: array[0..$160-$FC-1] of Byte;
  F160: Single;
  F164: Single;
  F168: Single;
  F16C: Single;
  Pad3: array[0..3] of Byte;
  F174: Boolean;
  F175: Boolean;
  F176: Boolean;
end;
TM3 = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Double;
end;
TM2 = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TM3;
end;
TM1 = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TM2;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TQ;
  Pad1: array[0..$24-$18-1] of Byte;
  F24: Boolean;
  Pad2: array[0..$38-$25-1] of Byte;
  F38: Single;
  procedure dep_004CC5F8(P: TObject);
  function dep_007F9D28: Boolean;
  function dep_004CC5C8: TM1;
  procedure sub_007F9E24(P: TObject);
end;
implementation
procedure TQB.V0; begin end;
procedure TQB.V1; begin end;
procedure TQB.V2; begin end;
procedure TQB.V3; begin end;
procedure TQB.V4; begin end;
procedure TQB.V5; begin end;
procedure TQB.V6; begin end;
procedure TQB.V7; begin end;
procedure TQB.V8; begin end;
procedure TQB.V9; begin end;
procedure TQB.V10; begin end;
procedure TQB.V11; begin end;
procedure TQB.V13; begin end;
procedure TQB.V12(P: TObject); begin end;
procedure TQB.V14(B: Boolean); begin end;
procedure TX.dep_004CC5F8(P: TObject); begin end;
function TX.dep_007F9D28: Boolean; begin Result := False; end;
function TX.dep_004CC5C8: TM1; begin Result := nil; end;
procedure TX.sub_007F9E24(P: TObject);
begin
  dep_004CC5F8(P);
  if F24 then begin
    if dep_007F9D28 then begin
      if not F14.F64 then begin
        F14.V14(True);
        if dep_004CC5C8 <> nil then begin
          F14.FF8 := dep_004CC5C8.F5C.F68.F50;
          F14.FF4 := dep_004CC5C8.F5C.F68.F50;
        end;
        if F38 > 0 then
          with F14 do begin
            F160 := 0;
            F164 := 1;
            F168 := Self.F38;
            F16C := 0;
            F174 := True;
            F176 := False;
          end;
      end;
    end else if F14.F64 then begin
      if F38 > 0 then begin
        if (F14.F168 = 0) or not F14.F176 or (F14.F164 <> 0) then begin
          F14.F160 := 1;
          F14.F164 := 0;
          F14.F168 := F38;
          F14.F16C := 0;
          F14.F174 := True;
          F14.F176 := True;
        end;
      end else
        F14.V14(False);
    end;
  end;
  F14.V12(P);
end;
end.
