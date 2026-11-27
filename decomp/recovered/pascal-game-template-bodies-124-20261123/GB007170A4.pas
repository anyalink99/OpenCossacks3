//va=7170A4
//size=288
//sym=TX.sub_007170A4
//keep=@TX.sub_007170A4
unit GB007170A4;
interface
type
TS = set of 0..7;
TPt = packed record X, Y: Integer; end;
TR = record A, B, C, D: Single; end;
TH = class(TObject)
  procedure dep_0073E82C(Sender: TObject; Shift: TS; WheelDelta: Integer; MousePos: TPt; var Handled: Boolean);
  procedure dep_00741B50(Sender: TObject; Shift: TS; WheelDelta: Integer; MousePos: TPt; var Handled: Boolean);
end;
TO2 = class(TObject)
  procedure dep_005A6B44(A, B: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TH;
  F68: TH;
  Pad1: array[0..$74-$6C-1] of Byte;
  F74: Byte;
  Pad2: array[0..$94-$75-1] of Byte;
  F94: Integer;
  F98: Integer;
  Pad3: array[0..$A4-$9C-1] of Byte;
  FA4: TR;
  FB4: TR;
  procedure dep_00716858(A, B: Integer);
  function dep_007174B4: TO2;
  procedure dep_0071749C;
  procedure sub_007170A4(Sender: TObject; Shift: TS; WheelDelta: Integer; MousePos: TPt; var Handled: Boolean);
end;
procedure dep_004A229C(var A: TR; const B: TR);
function dep_008CECB0(const S: AnsiString): AnsiString;
implementation
procedure TH.dep_0073E82C(Sender: TObject; Shift: TS; WheelDelta: Integer; MousePos: TPt; var Handled: Boolean); begin end;
procedure TH.dep_00741B50(Sender: TObject; Shift: TS; WheelDelta: Integer; MousePos: TPt; var Handled: Boolean); begin end;
procedure TO2.dep_005A6B44(A, B: Integer); begin end;
procedure TX.dep_00716858(A, B: Integer); begin end;
function TX.dep_007174B4: TO2; begin Result := nil; end;
procedure TX.dep_0071749C; begin end;
procedure dep_004A229C(var A: TR; const B: TR); begin end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin end;
procedure TX.sub_007170A4(Sender: TObject; Shift: TS; WheelDelta: Integer; MousePos: TPt; var Handled: Boolean);
begin
  try
    dep_00716858(F94, F98);
    if F74 = 1 then
      F64.dep_0073E82C(Sender, Shift, WheelDelta, MousePos, Handled)
    else if F74 = 2 then
      F68.dep_00741B50(Sender, Shift, WheelDelta, MousePos, Handled);
    dep_004A229C(FA4, FB4);
    dep_007174B4.dep_005A6B44(F94, F98);
  except
    dep_008CECB0('OnException: MouseWheel');
    dep_0071749C;
  end;
end;
end.
