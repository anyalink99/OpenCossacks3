unit GB006CBFA0;
interface
type
TV006CBFA0 = class;
TV006CBFA0 = class(TObject)
  Pad0: array[0..96] of Byte;
  F65: Boolean;
  procedure sub_006CBFA0;
end;
procedure dep_004CCB84(P0: Integer); stdcall;
implementation
procedure dep_004CCB84(P0: Integer); stdcall;
begin end;
procedure TV006CBFA0.sub_006CBFA0;
begin
  if not F65 then Exit;
  dep_004CCB84(1065353216);
end;
end.
