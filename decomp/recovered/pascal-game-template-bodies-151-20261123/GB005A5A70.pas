unit GB005A5A70;
interface
type
TP = class(TObject)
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
  procedure v050; virtual; abstract;
  procedure v054; virtual; abstract;
  procedure v058; virtual; abstract;
  procedure v05C; virtual; abstract;
  procedure v060; virtual; abstract;
  procedure v064; virtual; abstract;
  procedure v068; virtual; abstract;
  procedure v06C; virtual; abstract;
  procedure v070; virtual; abstract;
  procedure v074; virtual; abstract;
  procedure v078; virtual; abstract;
  procedure v07C; virtual; abstract;
  procedure v080; virtual; abstract;
  procedure v084; virtual; abstract;
  procedure v088; virtual; abstract;
  procedure v08C; virtual; abstract;
  procedure v090; virtual; abstract;
  procedure v094; virtual; abstract;
  procedure v098; virtual; abstract;
  procedure v09C; virtual; abstract;
  procedure v0A0; virtual; abstract;
end;
TX = class(TP)
  Pad0: array[0..$180-5] of Byte;
  F180: Integer;
  procedure v0A0; override;
  procedure sub_005A5A70(Value: Integer);
end;
implementation
procedure TX.v0A0; begin end;
procedure TX.sub_005A5A70(Value: Integer);
begin
  if Value <> F180 then
  begin
    F180 := Value;
    v0A0;
  end;
end;
end.
