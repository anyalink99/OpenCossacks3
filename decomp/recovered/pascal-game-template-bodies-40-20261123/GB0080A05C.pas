unit GB0080A05C;
interface
type
TV0080A05C = class;
TW0080A05C_1 = class;
TW0080A05C_2 = class;
TW0080A05C_3 = class;
TP0080A05C = class(TObject) destructor Destroy; override; end;
TV0080A05C = class(TP0080A05C)
  Pad0: array[0..299] of Byte;
  F130: TW0080A05C_2;
  F134: TW0080A05C_3;
  F138: TW0080A05C_1;
  destructor Destroy; override;
end;
TW0080A05C_1 = class(TObject)
  procedure dep_0080C824(P0: TObject);
end;
TW0080A05C_2 = class(TObject)

end;
TW0080A05C_3 = class(TObject)

end;
implementation
procedure TW0080A05C_1.dep_0080C824(P0: TObject);
begin end;
destructor TP0080A05C.Destroy;
begin end;
destructor TV0080A05C.Destroy;
begin
  if F138 <> nil then begin
F138.dep_0080C824(Self);
end;
  F130.Free;
  F134.Free;
  inherited Destroy;
end;
end.
