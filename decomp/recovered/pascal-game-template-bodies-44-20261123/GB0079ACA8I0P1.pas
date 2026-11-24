unit GB0079ACA8I0P1;
interface
type
TV0079ACA8 = class;
TW0079ACA8_1 = class;
TW0079ACA8_2 = class;
TV0079ACA8 = class(TObject)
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
  procedure V19; virtual;
  function dep_0079ACF0: Integer;
  procedure sub_0079ACA8(A: TW0079ACA8_1);
end;
TW0079ACA8_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0079AC88(P0: Integer): Integer;
end;
TW0079ACA8_2 = class(TObject)

end;
procedure dep_00792294(P0: TObject; P1: Integer);
implementation
procedure TV0079ACA8.V0;
begin end;
procedure TV0079ACA8.V1;
begin end;
procedure TV0079ACA8.V2;
begin end;
procedure TV0079ACA8.V3;
begin end;
procedure TV0079ACA8.V4;
begin end;
procedure TV0079ACA8.V5;
begin end;
procedure TV0079ACA8.V6;
begin end;
procedure TV0079ACA8.V7;
begin end;
procedure TV0079ACA8.V8;
begin end;
procedure TV0079ACA8.V9;
begin end;
procedure TV0079ACA8.V10;
begin end;
procedure TV0079ACA8.V11;
begin end;
procedure TV0079ACA8.V12;
begin end;
procedure TV0079ACA8.V13;
begin end;
procedure TV0079ACA8.V14;
begin end;
procedure TV0079ACA8.V15;
begin end;
procedure TV0079ACA8.V16;
begin end;
procedure TV0079ACA8.V17;
begin end;
procedure TV0079ACA8.V18;
begin end;
procedure TV0079ACA8.V19;
begin end;
function TV0079ACA8.dep_0079ACF0: Integer;
begin Result := 0; end;
function TW0079ACA8_1.dep_0079AC88(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00792294(P0: TObject; P1: Integer);
begin end;
procedure TV0079ACA8.sub_0079ACA8(A: TW0079ACA8_1);
var L2: TW0079ACA8_2; I1: Integer;
begin
  V19;
  for I1 := 0 to ((A.FC) - 1) do begin
L2 := TW0079ACA8_2(dep_0079ACF0);
dep_00792294(L2, A.dep_0079AC88(I1));
end;
end;
end.
