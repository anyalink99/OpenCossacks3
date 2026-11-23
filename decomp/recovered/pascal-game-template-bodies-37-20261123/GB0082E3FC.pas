unit GB0082E3FC;
interface
type
TV0082E3FC = class;
TV0082E3FC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_0082E414;
  procedure dep_0082E360(P0: Integer);
  procedure sub_0082E3FC;
end;
implementation
procedure TV0082E3FC.dep_0082E414;
begin end;
procedure TV0082E3FC.dep_0082E360(P0: Integer);
begin end;
procedure TV0082E3FC.sub_0082E3FC;
begin
  dep_0082E414;
  dep_0082E360(F8);
end;
end.
