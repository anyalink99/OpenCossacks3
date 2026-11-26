unit GB00770DF4;
interface
type
TS = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  function VC(I: Integer): AnsiString; virtual; abstract;
  procedure v4; virtual; abstract;
  function V14: Integer; virtual; abstract;
  procedure w6; virtual; abstract;
  procedure w7; virtual; abstract;
  procedure w8; virtual; abstract;
  procedure w9; virtual; abstract;
  procedure w10; virtual; abstract;
  procedure w11; virtual; abstract;
  procedure w12; virtual; abstract;
  procedure w13; virtual; abstract;
  procedure w14; virtual; abstract;
  procedure w15; virtual; abstract;
  procedure w16; virtual; abstract;
  procedure w17; virtual; abstract;
  procedure V48(I: Integer); virtual; abstract;
end;
TG = class(TObject)
  procedure dep_00863A38(const S: AnsiString);
end;
TX = class(TObject)
  Pad0: array[0..$2C0-5] of Byte;
  F2C0: TG;
  Pad1: array[0..$388-$2C4-1] of Byte;
  F388: TS;
  procedure dep_0076C95C;
  procedure sub_00770DF4;
end;
implementation
procedure TG.dep_00863A38(const S: AnsiString); begin end;
procedure TX.dep_0076C95C; begin end;
procedure TX.sub_00770DF4;
var S: AnsiString;
begin
  if F2C0 <> nil then
    while F388.V14 > 0 do begin
      S := F388.VC(0);
      F2C0.dep_00863A38(S);
      dep_0076C95C;
      F388.V48(0);
    end;
end;
end.
