unit GB00859D2C;
//M TX.sub_00859D2C
interface
type
TS16 = set of 0..15;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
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
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: AnsiString;
  F10: TS16;
  F14: TL;
  Pad0: array[0..$1C-$18-1] of Byte;
  F1C: Boolean;
  Pad1: array[0..$28-$1D-1] of Byte;
  F28: Boolean;
  F29: Boolean;
  Pad2: array[0..$2C-$2A-1] of Byte;
  F2C: Integer;
  F30: Boolean;
  F31: Boolean;
  Pad3: array[0..$34-$32-1] of Byte;
  F34, F38, F3C, F40, F44, F48, F4C, F50, F54, F58, F5C: Integer;
  procedure sub_00859D2C;
end;
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
procedure TL.V3; begin end;
procedure TL.V4; begin end;
procedure TL.V5; begin end;
procedure TL.V6; begin end;
procedure TL.V7; begin end;
procedure TL.V8; begin end;
procedure TL.V9; begin end;
procedure TL.V10; begin end;
procedure TL.V11; begin end;
procedure TL.V12; begin end;
procedure TL.V13; begin end;
procedure TL.V14; begin end;
procedure TL.V15; begin end;
procedure TL.V16; begin end;
procedure TL.V17; begin end;
procedure TL.V18; begin end;
procedure TX.sub_00859D2C;
var I: Integer;
begin
  F8 := '';
  FC := '';
  F10 := [];
  for I := 0 to F14.FC - 1 do F14.dep_0089DF30(I).Free;
  F14.V18;
  F1C := True;
  F31 := False;
  F28 := False;
  F29 := False;
  F2C := 0;
  F30 := False;
  F34 := -1; F38 := -1; F3C := -1; F40 := -1; F44 := -1; F48 := -1;
  F4C := -1; F50 := -1; F54 := -1; F58 := -1; F5C := -1;
end;
end.
