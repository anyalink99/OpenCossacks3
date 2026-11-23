unit GB00541FB8;
interface
type
TV00541FB8 = class;
TV00541FB8 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Single;
  F1C: Single;
  Pad1: array[0..3] of Byte;
  F24: Single;
  procedure sub_00541FB8;
end;
procedure dep_004A6A5C(P0: Single); stdcall;
implementation
procedure dep_004A6A5C(P0: Single); stdcall;
begin end;
procedure TV00541FB8.sub_00541FB8;
begin
  dep_004A6A5C((((F1C - F18) / F24) + 0.5));
end;
end.
