unit GB0088D73C;
interface
type
TW0088D73C_0 = class;
TV0088D73C = class;
TW0088D73C_2 = class;
TW0088D73C_0 = class(TObject)

end;
TV0088D73C = class(TObject)
  Pad0: array[0..219] of Byte;
  FE0: TW0088D73C_2;
  FE4: TW0088D73C_0;
  procedure dep_0088C708(P0: Integer);
  procedure sub_0088D73C(A: Integer);
end;
TW0088D73C_2 = class(TObject)

end;
implementation
procedure TV0088D73C.dep_0088C708(P0: Integer);
begin end;
procedure TV0088D73C.sub_0088D73C(A: Integer);
begin
  FE4.Free;
  FE0.Free;
  dep_0088C708(A);
end;
end.
