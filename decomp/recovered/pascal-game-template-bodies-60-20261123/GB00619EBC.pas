unit GB00619EBC;
interface
type
TW00619EBC_0 = class;
TV00619EBC = class;
TW00619EBC_2 = class;
TW00619EBC_3 = class;
TW00619EBC_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00619EBC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00619EBC_2;
  F10: TW00619EBC_3;
  procedure sub_00619EBC(A: TW00619EBC_0; B: Integer; S0: Single; S1: Single; S2: Single);
end;
TW00619EBC_2 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  F18: Integer;
end;
TW00619EBC_3 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  F18: Integer;
end;
procedure dep_004A2188(P0: Integer; P1: Single; P2: Single; P3: Single);
implementation
function TW00619EBC_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure dep_004A2188(P0: Integer; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV00619EBC.sub_00619EBC(A: TW00619EBC_0; B: Integer; S0: Single; S1: Single; S2: Single);
begin
  if A.dep_0040BE30('Axis1Dir') then begin
dep_004A2188((Integer(FC) + 8), S0, S1, S2);
end else begin
if A.dep_0040BE30('Axis1WheelLeftPosition') then begin
dep_004A2188((FC.F14 + 4), S0, S1, S2);
end else begin
if A.dep_0040BE30('Axis1WheelRightPosition') then begin
dep_004A2188((FC.F18 + 4), S0, S1, S2);
end else begin
if A.dep_0040BE30('Axis2Dir') then begin
dep_004A2188((Integer(F10) + 8), S0, S1, S2);
end else begin
if A.dep_0040BE30('Axis2WheelLeftPosition') then begin
dep_004A2188((F10.F14 + 4), S0, S1, S2);
end else begin
if not A.dep_0040BE30('Axis2WheelRightPosition') then Exit;
dep_004A2188((F10.F18 + 4), S0, S1, S2);
end;
end;
end;
end;
end;
end;
end.
