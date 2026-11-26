unit GB0076DFB4;
interface
type
TC0086724C = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
end;
T2C0 = class(TObject)
  procedure dep_00863FD0(const Name, Value: AnsiString);
end;
TX = class(TObject)
  Pad0: array[0..$2A8-$4-1] of Byte;
  F2A8: TC0086724C;
  Pad1: array[0..$2C0-$2AC-1] of Byte;
  F2C0: T2C0;
  procedure dep_00770E7C(K: Byte; P: TC0086724C);
  procedure dep_0076D02C;
  procedure dep_00770EB4;
  procedure sub_0076DFB4(P: TObject);
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
procedure T2C0.dep_00863FD0(const Name, Value: AnsiString); begin end;
procedure TX.dep_00770E7C(K: Byte; P: TC0086724C); begin end;
procedure TX.dep_0076D02C; begin end;
procedure TX.dep_00770EB4; begin end;
function dep_0040C758(V: Integer): AnsiString; begin end;
procedure TX.sub_0076DFB4(P: TObject);
begin
  if (P is TC0086724C) and (F2C0 <> nil) then
  begin
    dep_00770E7C(4, TC0086724C(P));
    F2C0.dep_00863FD0('ElementHandle', dep_0040C758(Integer(P)));
    F2C0.dep_00863FD0('tag', dep_0040C758(TC0086724C(P).FC));
    F2C0.dep_00863FD0('Status', 'mouseenter');
    dep_0076D02C;
    F2A8 := TC0086724C(P);
    dep_00770EB4;
  end;
end;
end.
