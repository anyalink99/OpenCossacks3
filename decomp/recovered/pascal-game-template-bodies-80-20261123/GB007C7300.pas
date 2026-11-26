unit GB007C7300;
//M TX.sub_007C7300
interface
type
TX = class;
TV = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: AnsiString;
  procedure dep_0078ED30(X: TX);
  procedure dep_0078EC30(X: TX);
  function dep_0078E2B0: Integer;
end;
T8 = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: Integer;
  F1C: AnsiString;
end;
TC8 = class(TObject)
  F4: Integer;
  F8: T8;
  function dep_00846764(P: T8): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: Boolean;
  Pad1: array[0..$A8-$A1-1] of Byte;
  FA8: TV;
  Pad2: array[0..$C8-$AC-1] of Byte;
  FC8: TC8;
  Pad3: array[0..$168-$CC-1] of Byte;
  F168: Integer;
  F16C: Integer;
  procedure sub_007C7300(V: TObject);
end;
implementation
procedure TV.dep_0078ED30(X: TX); begin end;
procedure TV.dep_0078EC30(X: TX); begin end;
function TV.dep_0078E2B0: Integer; begin Result := 0; end;
function TC8.dep_00846764(P: T8): Boolean; begin Result := False; end;
procedure TX.sub_007C7300(V: TObject);
begin
  if V = FA8 then Exit;
  if FA8 <> nil then FA8.dep_0078ED30(Self);
  FA8 := TV(V);
  F168 := -1;
  F16C := -1;
  if (V = nil) or (FC8 = nil) then Exit;
  with FC8 do
    if not dep_00846764(F8) then
      with TV(V) do begin
        Self.FC8.F8.F1C := FC;
        Self.FC8.F8.F18 := dep_0078E2B0;
      end;
  if FA0 then
    with TV(V) do begin
      dep_0078ED30(Self);
      dep_0078EC30(Self);
    end;
end;
end.
