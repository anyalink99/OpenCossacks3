unit GB0079993C;
//sym TX.DoProgress
interface
type
TProgressTimes = record
  deltaTime, newTime: Double;
end;
TX = class(TObject)
  Pad: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad2: array[0..$E8-$65-1] of Byte;
  FE8, FEC, FF0: Single;
  FF4, FF5: Boolean;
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
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14(B: Boolean); virtual;
  procedure dep_004CBB04(const progressTime: TProgressTimes);
  procedure DoProgress(const progressTime: TProgressTimes);
end;
implementation
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.V14(B: Boolean); begin end;
procedure TX.dep_004CBB04(const progressTime: TProgressTimes); begin end;
procedure TX.DoProgress(const progressTime: TProgressTimes);
begin
  if F64 then begin
    if FF4 then begin
      FEC := FEC - progressTime.deltaTime;
      if FEC < 0 then begin
        V14(False);
        FF4 := False;
      end;
    end;
    if FF5 then begin
      FF0 := FF0 + progressTime.deltaTime;
      if FF0 > FE8 then begin
        FF0 := 0;
        FF5 := False;
      end;
    end;
  end;
  dep_004CBB04(progressTime);
end;
end.
