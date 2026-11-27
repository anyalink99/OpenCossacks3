unit GB005BB178;
interface
type
TV = class(TObject)
  procedure v000; virtual; abstract;
  procedure v004; virtual; abstract;
  procedure v008; virtual; abstract;
  procedure v00C; virtual; abstract;
  procedure v010; virtual; abstract;
  procedure v014; virtual; abstract;
  procedure v018; virtual; abstract;
  procedure v01C; virtual; abstract;
  procedure v020; virtual; abstract;
  procedure v024; virtual; abstract;
  procedure v028; virtual; abstract;
  procedure v02C; virtual; abstract;
  procedure v030; virtual; abstract;
  procedure v034; virtual; abstract;
  procedure v038; virtual; abstract;
  procedure v03C; virtual; abstract;
  procedure v040; virtual; abstract;
  procedure v044; virtual; abstract;
  procedure v048; virtual; abstract;
  procedure v04C; virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: TV;
  procedure sub_005BB178;
end;
implementation

procedure TX.sub_005BB178;
begin
  F40.v04C;
end;
end.
