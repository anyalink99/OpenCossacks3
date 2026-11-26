unit GB00761270;
interface
type
TEv = procedure(Sender: TObject) of object;
TH = class(TObject)
  procedure dep_00760E40(Sender: TObject);
  procedure dep_00760F50(Sender: TObject);
end;
TQ = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TH;
  function dep_00425DDC: Integer;
end;
TP00761270 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TD00889D14 = class(TObject) constructor dep_00889D14(AOwner: TObject); end;
TD00889D14C = class of TD00889D14;
TD008867B8 = class(TObject) constructor dep_008867B8(AOwner: TObject); end;
TD008867B8C = class of TD008867B8;
TD00884810 = class(TObject) constructor dep_00884810(AOwner: TObject); end;
TD00884810C = class of TD00884810;
TD0087E9D0 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: TEv;
  constructor dep_0087E9D0(AOwner: TObject);
end;
TD0087E9D0C = class of TD0087E9D0;
TD0087B200 = class(TObject)
  Pad0: array[0..283] of Byte;
  F120: TEv;
  constructor dep_0087B200(AOwner: TObject);
end;
TD0087B200C = class of TD0087B200;
TD008038D0 = class(TObject) constructor dep_008038D0(AOwner: TObject); end;
TD008038D0C = class of TD008038D0;
TD008002A0 = class(TObject) constructor dep_008002A0(AOwner: TObject); end;
TD008002A0C = class of TD008002A0;
TD007F9B74 = class(TObject) constructor dep_007F9B74(AOwner: TObject); end;
TD007F9B74C = class of TD007F9B74;
TD007F1A00 = class(TObject) constructor dep_007F1A00(AOwner: TObject); end;
TD007F1A00C = class of TD007F1A00;
TV00761270 = class(TP00761270)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: Integer;
  F14: AnsiString;
  F18: TD00889D14;
  F1C: TD008867B8;
  F20: TD00884810;
  F24: TD0087E9D0;
  F28: TD0087B200;
  F2C: TD008038D0;
  F30: TD008002A0;
  F34: TD007F9B74;
  F38: TD007F1A00;
  procedure dep_007611EC(const S: AnsiString);
  constructor Create(P: TQ);
end;
var dep_00887D14: TD00889D14C; dep_00885104: TD008867B8C; dep_00881460: TD00884810C;
  dep_0087DF3C: TD0087E9D0C; dep_008795F4: TD0087B200C; dep_00801F54: TD008038D0C;
  dep_007FEB9C: TD008002A0C; dep_007F8A14: TD007F9B74C; dep_007ECB68: TD007F1A00C;
function dep_0040DDF8(const F: AnsiString; const Args: array of const): AnsiString;
implementation
function dep_0040DDF8(const F: AnsiString; const Args: array of const): AnsiString; begin end;
procedure TH.dep_00760E40(Sender: TObject); begin end;
procedure TH.dep_00760F50(Sender: TObject); begin end;
function TQ.dep_00425DDC: Integer; begin Result := 0; end;
constructor TP00761270.Create(AOwner: TObject); begin end;
constructor TD00889D14.dep_00889D14(AOwner: TObject); begin end;
constructor TD008867B8.dep_008867B8(AOwner: TObject); begin end;
constructor TD00884810.dep_00884810(AOwner: TObject); begin end;
constructor TD0087E9D0.dep_0087E9D0(AOwner: TObject); begin end;
constructor TD0087B200.dep_0087B200(AOwner: TObject); begin end;
constructor TD008038D0.dep_008038D0(AOwner: TObject); begin end;
constructor TD008002A0.dep_008002A0(AOwner: TObject); begin end;
constructor TD007F9B74.dep_007F9B74(AOwner: TObject); begin end;
constructor TD007F1A00.dep_007F1A00(AOwner: TObject); begin end;
procedure TV00761270.dep_007611EC(const S: AnsiString); begin end;
constructor TV00761270.Create(P: TQ);
var S: AnsiString;
begin
  inherited Create(P);
  F18 := dep_00887D14.dep_00889D14(nil);
  F1C := dep_00885104.dep_008867B8(nil);
  F20 := dep_00881460.dep_00884810(nil);
  F24 := dep_0087DF3C.dep_0087E9D0(nil);
  F24.F40 := P.F18.dep_00760E40;
  F28 := dep_008795F4.dep_0087B200(nil);
  F28.F120 := P.F18.dep_00760F50;
  F2C := dep_00801F54.dep_008038D0(nil);
  F30 := dep_007FEB9C.dep_008002A0(nil);
  F34 := dep_007F8A14.dep_007F9B74(nil);
  F38 := dep_007ECB68.dep_007F1A00(nil);
  F14 := '';
  FC := P.dep_00425DDC;
  S := dep_0040DDF8('LibSourceName%d', [P.dep_00425DDC]);
  dep_007611EC(S);
end;
end.
