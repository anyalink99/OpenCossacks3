unit GB007F1D24;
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
  Pad1: array[0..$FC-$65-1] of Byte;
  FFC: Single;
  F100: Single;
  Pad2: array[0..$15C-$104-1] of Byte;
  F15C: Single;
  F160: Single;
  F164: Single;
  F168: Single;
  Pad3: array[0..3] of Byte;
  F170: Boolean;
  F171: Boolean;
  F172: Boolean;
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
  Pad1: array[0..$34-$18-1] of Byte;
  F34: Boolean;
  Pad2: array[0..$48-$35-1] of Byte;
  F48: Single;
  Pad3: array[0..$50-$4C-1] of Byte;
  F50: Boolean;
  procedure dep_004CC5F8(P: TObject);
  function dep_007F1C28: Boolean;
  function dep_004CC5C8: TM1;
  procedure sub_007F1D24(P: TObject);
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
function TX.dep_007F1C28: Boolean; begin Result := False; end;
function TX.dep_004CC5C8: TM1; begin Result := nil; end;
procedure TX.sub_007F1D24(P: TObject);
begin
  dep_004CC5F8(P);
  if F34 then begin
    if dep_007F1C28 then begin
      if not F14.F64 then begin
        F14.V14(True);
        if dep_004CC5C8 <> nil then begin
          F14.F100 := dep_004CC5C8.F5C.F68.F50;
          F14.FFC := dep_004CC5C8.F5C.F68.F50;
        end;
        if F48 > 0 then
          with F14 do begin
            F15C := 0;
            F160 := 1;
            F164 := Self.F48;
            F168 := 0;
            F170 := True;
            F172 := False;
          end;
      end;
    end else if F14.F64 then begin
      if F48 > 0 then begin
        if (F14.F164 = 0) or not F14.F172 or (F14.F160 <> 0) then begin
          F14.F15C := 1;
          F14.F160 := 0;
          F14.F164 := F48;
          F14.F168 := 0;
          F14.F170 := True;
          F14.F172 := True;
        end;
      end else
        F14.V14(False);
    end;
  end;
  F14.V12(P);
  if F50 then Free;
end;
end.
