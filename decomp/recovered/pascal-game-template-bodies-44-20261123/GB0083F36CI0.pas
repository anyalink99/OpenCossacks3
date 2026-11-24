unit GB0083F36CI0;
interface
type
TW0083F36C_0 = class;
TV0083F36C = class;
TW0083F36C_2 = class;
TW0083F36C_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): TW0083F36C_2;
  procedure dep_0089E038(P0: TObject);
end;
TV0083F36C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0083F36C_0;
  procedure sub_0083F36C;
end;
TW0083F36C_2 = class(TObject)

end;
implementation
function TW0083F36C_0.dep_0089DF30(P0: Integer): TW0083F36C_2;
begin Result := nil; end;
procedure TW0083F36C_0.dep_0089E038(P0: TObject);
begin end;
procedure TV0083F36C.sub_0083F36C;
var I1: Integer; L2: TW0083F36C_2;
begin
  for I1 := ((FC.FC) - 1) downto 0 do begin
L2 := FC.dep_0089DF30(I1);
if L2 <> nil then begin
L2.Destroy;
FC.dep_0089E038(L2);
end;
end;
end;
end.
