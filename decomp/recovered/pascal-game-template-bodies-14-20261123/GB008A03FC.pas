unit GB008A03FC;
interface
type
TW008A03FC_0 = class;
TV008A03FC = class;
TW008A03FC_2 = class;
TW008A03FC_0 = class(TObject)  function dep_0048B538: Integer; end;
TV008A03FC = class(TObject) Pad0: array[0..759] of Byte; F2FC: TW008A03FC_0; F300: TW008A03FC_2; procedure sub_008A03FC; end;
TW008A03FC_2 = class(TObject)  procedure dep_0048B2C8(P0: Integer); end;
implementation
function TW008A03FC_0.dep_0048B538: Integer;
begin Result := 0; end;
procedure TW008A03FC_2.dep_0048B2C8(P0: Integer);
begin end;
procedure TV008A03FC.sub_008A03FC;
begin F300.dep_0048B2C8(F2FC.dep_0048B538); end;
end.
