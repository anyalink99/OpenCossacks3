unit GB0055DEC4;
interface
type
TI = class(TObject)
  F4: Integer;
  F8: Single;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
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
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TL;
  procedure sub_0055DEC4;
end;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure TX.sub_0055DEC4;
var I: Integer;
begin
  for I := 0 to F38.FC - 1 do
    F38.dep_0089DF30(I).F8 := 0;
  F38.V19;
end;
end.
