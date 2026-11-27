unit GB00733C28;
interface
type
TFl = set of (e0, e1, e2, e3, e4, e5, e6, e7);
TA = class(TObject) public
  FPad: array[0..$13] of Byte; F18: TObject;
  function dep_00864238(P: TObject): Single;
end;
TH = class(TObject)
  procedure dep_005B4620(var K: Byte; N: Integer);
  procedure dep_005B479C(P: TObject);
  procedure dep_005B468C(S: Single);
end;
TS = class(TObject) public
  FPad: array[0..$113] of Byte; F118: Pointer; F11C: TA;
  procedure sub_00733C28(P: TObject; B: Boolean);
end;
function dep_008660B8(O: TObject; P: TObject): Integer;
implementation
function TA.dep_00864238(P: TObject): Single; begin Result := 0; end;
procedure TH.dep_005B4620(var K: Byte; N: Integer); begin end;
procedure TH.dep_005B479C(P: TObject); begin end;
procedure TH.dep_005B468C(S: Single); begin end;
function dep_008660B8(O: TObject; P: TObject): Integer; begin Result := 0; end;
procedure TS.sub_00733C28(P: TObject; B: Boolean);
var K: Byte;
begin
  if (F118 = nil) or B and not ByteBool(Ord(dep_008660B8(F11C.F18, P) and 2 <> 0)) then Exit;
  K := 3;
  TH(F118).dep_005B4620(K, 1);
  TH(F118).dep_005B479C(P);
  TH(F118).dep_005B468C(F11C.dep_00864238(P));
end;
end.
