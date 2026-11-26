unit GB0076F828;
interface
type
TEv = procedure(Sender: TObject) of object;
TP = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: AnsiString;
end;
TOb = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  Pad1: array[0..$B0-$10-1] of Byte;
  FB0: Integer;
  Pad2: array[0..$118-$B4-1] of Byte;
  F118: TEv;
  F120: TEv;
  F128: TEv;
  F130: TEv;
  F138: TEv;
  Pad3: array[0..$174-$140-1] of Byte;
  F174: AnsiString;
  Pad4: array[0..$180-$178-1] of Byte;
  F180: Integer;
  Pad5: array[0..$288-$184-1] of Byte;
  F288: TEv;
  F290: TEv;
  F298: TEv;
end;
TM = class(TObject)
  procedure dep_0057E844(O: TOb; const S: AnsiString);
end;
TV0076F828 = class(TObject)
  Pad0: array[0..$268-$4-1] of Byte;
  F268: TM;
  Pad1: array[0..$274-$26C-1] of Byte;
  F274: Integer;
  procedure dep_0076DFB4(Sender: TObject);
  procedure dep_0076E0CC(Sender: TObject);
  procedure sub_0076F828(O: TOb; P: TP);
end;
implementation
procedure TM.dep_0057E844(O: TOb; const S: AnsiString); begin end;
procedure TV0076F828.dep_0076DFB4(Sender: TObject); begin end;
procedure TV0076F828.dep_0076E0CC(Sender: TObject); begin end;
procedure TV0076F828.sub_0076F828(O: TOb; P: TP);
begin
  if (O <> nil) and (P <> nil) then
  begin
    F268.dep_0057E844(O, P.F14);
    O.F290 := nil;
    O.F288 := nil;
    O.F298 := nil;
    O.F130 := dep_0076DFB4;
    O.F138 := dep_0076E0CC;
    O.F120 := nil;
    O.F118 := nil;
    O.F128 := nil;
    O.F174 := P.F14;
    O.FC := 0;
    O.F180 := -1;
    if O.FB0 < 1 then O.FB0 := F274;
  end;
end;
end.
