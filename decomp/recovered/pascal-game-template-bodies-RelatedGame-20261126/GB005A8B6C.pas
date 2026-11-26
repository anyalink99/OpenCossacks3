unit GB005A8B6C;
interface
type
TNE = procedure(Sender: TObject) of object;
TL = class(TObject)
  Pad0: array[0..$B4-4-1] of Byte;
  FB4: Byte;
  FB5: Byte;
  Pad1: array[0..1] of Byte;
  FB8: Integer;
  FBC: Integer;
  Pad2: array[0..$C5-$C0-1] of Byte;
  FC5: Boolean;
  Pad3: array[0..$118-$C6-1] of Byte;
  F118: TNE;
  F120: TNE;
  Pad4: array[0..$298-$128-1] of Byte;
  F298: TNE;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(const P: AnsiString); virtual;
end;
TX = class(TObject)
  Pad0: array[0..$270-4-1] of Byte;
  F270: TL;
  Pad1: array[0..$290-$274-1] of Byte;
  F290: Boolean;
  procedure dep_005A86D8(Sender: TObject);
  procedure dep_005A8664(Sender: TObject);
  procedure dep_005A87F8(Sender: TObject);
  procedure sub_005A8B6C(const P: AnsiString; B: Boolean);
end;
implementation
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2(const P: AnsiString); begin end;
procedure TX.dep_005A86D8(Sender: TObject); begin end;
procedure TX.dep_005A8664(Sender: TObject); begin end;
procedure TX.dep_005A87F8(Sender: TObject); begin end;
procedure TX.sub_005A8B6C(const P: AnsiString; B: Boolean);
var L: TL;
begin
  B := B;  B := B;  B := B;  B := B;  B := B;  B := B;  B := B;  B := B;  B := B;  B := B;  B := B;  B := B;  B := B;

  if P <> '' then
  begin
    L := F270;
    L.V2(P);

    L.F298 := dep_005A86D8;
    L.F118 := dep_005A8664;
    L.F120 := dep_005A87F8;
    L.FC5 := False;
    if B then
      if F290 then
      begin
        L.FB5 := 4; L.FB4 := 7; L.FB8 := 0; L.FBC := 0;
      end
      else
      begin
        L.FB5 := 7; L.FB4 := 4; L.FB8 := 0; L.FBC := 0;
      end;
  end;
end;
end.
