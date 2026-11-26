unit GB008F0200;
interface
type
TK = class(TObject)
  procedure dep_00717378(Sender: TObject; var Key: Char);
end;
TX = class(TObject)
  Pad0: array[0..$2FC-5] of Byte;
  F2FC: TK;
  procedure sub_008F0200(Sender: TObject; var Key: Char);
end;
implementation
procedure TK.dep_00717378(Sender: TObject; var Key: Char); begin end;
procedure TX.sub_008F0200(Sender: TObject; var Key: Char);
begin
  if F2FC <> nil then F2FC.dep_00717378(Sender, Key);
end;
end.
