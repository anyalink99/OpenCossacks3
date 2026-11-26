unit GB0088941C;
interface
type
TR = packed record A, B: Pointer; Pad: array[0..7] of Byte; end;
TP = class(TObject)
  destructor Destroy; override;
end;
{$A1}
TOSWParticleFXRenderer = class(TP)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TObject;
  Pad1: array[0..$C5-$A4-1] of Byte;
  FC5: array[0..127] of TR;
  procedure dep_00889498;
  destructor Destroy; override;
end;
{$A8}
procedure dep_00402EAC(P: Pointer);
implementation
destructor TP.Destroy; begin end;
procedure TOSWParticleFXRenderer.dep_00889498; begin end;
procedure dep_00402EAC(P: Pointer); begin end;
destructor TOSWParticleFXRenderer.Destroy;
var I: Integer;
begin
  for I := 0 to 127 do begin
    dep_00402EAC(FC5[I].A);
    dep_00402EAC(FC5[I].B);
  end;
  dep_00889498;
  FA0.Free;
  inherited Destroy;
end;
end.
