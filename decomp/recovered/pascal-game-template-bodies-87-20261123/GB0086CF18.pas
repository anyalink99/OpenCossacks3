unit GB0086CF18;
interface
type
TG = record F0: Integer; F4: Integer; end;
PG = ^TG;
TW = class(TObject)
  procedure dep_004EFAFC(P: TObject);
end;
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PG;
end;
TX = class(TObject)
  Pad0: array[0..$210-5] of Byte;
  F210: TW;
  procedure sub_0086CF18(P: TP);
end;
procedure dep_0088F148(var G: TG; B: Byte);
procedure dep_0088F7BC(var G: TG);
procedure dep_004AFCD4;
implementation
procedure TW.dep_004EFAFC(P: TObject); begin end;
procedure dep_004AFCD4; begin end;
procedure dep_0088F148(var G: TG; B: Byte); begin end;
procedure dep_0088F7BC(var G: TG); begin end;
procedure TX.sub_0086CF18(P: TP);
begin
  dep_004AFCD4;
  F210.dep_004EFAFC(P);
  dep_0088F148(P.F64^, 3);
  dep_0088F148(P.F64^, 2);
  dep_0088F148(P.F64^, 0);
  dep_0088F7BC(P.F64^);
end;
end.