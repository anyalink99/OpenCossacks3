unit GB00595830;
//SYM TX.sub_00595830
interface
type
TS = set of 0..7;
TX = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TS;
  Pad1: array[0..$A0-$3D-1] of Byte;
  FA0: AnsiString;
  FA4: Boolean;
  Pad2: array[0..2] of Byte;
  FA8: Single;
  FAC: Single;
  FB0: Single;
  FB4: Boolean;
  Pad3: array[0..$C8-$B5-1] of Byte;
  FC8: Integer;
  FCC: Integer;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14(B: Boolean); virtual; abstract;
  procedure sub_00595830;
end;
implementation
procedure TX.sub_00595830;
var I: Integer;
begin
  V14(True);
  FA4 := True;
  FA0 := 'Particles';
  FA8 := 50;
  FAC := 50;
  FB0 := 50;
  FB4 := True;
  I := 0;
  FC8 := I;
  FCC := I;
  F3C := F3C - [3];
end;
end.
