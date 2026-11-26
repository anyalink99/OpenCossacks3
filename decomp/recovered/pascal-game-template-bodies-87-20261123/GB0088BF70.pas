unit GB0088BF70;
interface
type
TA = class(TObject)
  procedure V0; virtual; procedure V1; virtual;
  procedure V2(Source: TObject); virtual;
end;
TC0088827C = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TA;
  F10: TA;
  F14: Integer;
  Pad1: array[0..$28-$18-1] of Byte;
  F28: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TA;
  F10: TA;
  F14: Integer;
  Pad1: array[0..$28-$18-1] of Byte;
  F28: Integer;
  procedure dep_00425698(Source: TObject);
  procedure Assign(Source: TObject);
end;
implementation
procedure TA.V0; begin end; procedure TA.V1; begin end;
procedure TA.V2(Source: TObject); begin end;
procedure TX.dep_00425698(Source: TObject); begin end;
procedure TX.Assign(Source: TObject);
begin
  if Source is TC0088827C then begin
    with TC0088827C(Source) do begin
      Self.FC.V2(FC);
      Self.F10.V2(F10);
      Self.F14 := F14;
      Self.F28 := F28;
    end;
  end else dep_00425698(Source);
end;
end.
