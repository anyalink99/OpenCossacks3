unit GB0083F0F4;
interface
type
TV0083F0F4 = class;
TW0083F0F4_1 = class;
TP0083F0F4 = class(TObject) destructor Destroy; override; end;
TV0083F0F4 = class(TP0083F0F4)
  Pad0: array[0..7] of Byte;
  FC: TW0083F0F4_1;
  procedure dep_0083F36C;
  destructor Destroy; override;
end;
TW0083F0F4_1 = class(TObject)

end;
implementation
procedure TV0083F0F4.dep_0083F36C;
begin end;
destructor TP0083F0F4.Destroy;
begin end;
destructor TV0083F0F4.Destroy;
begin
  dep_0083F36C;
  FC.Destroy;
  inherited Destroy;
end;
end.
