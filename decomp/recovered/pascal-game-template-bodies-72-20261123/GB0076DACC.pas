unit GB0076DACC;
//sym=TS.sub_0076DACC
//keep_classes=["TC0086724C"]
interface
type
TC0086724C = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$180-$10-1] of Byte;
  F180: Integer;
end;
TD = class(TObject)
  procedure dep_00863FD0(const K, V: AnsiString);
  procedure dep_00863A54(V: Integer);
end;
TS = class(TObject)
  Pad0: array[0..$2A4-5] of Byte;
  F2A4: Integer;
  Pad1: array[0..$2C0-$2A8-1] of Byte;
  F2C0: TD;
  Pad2: array[0..$370-$2C4-1] of Byte;
  F370: Byte;
  procedure dep_00770E7C(B: Boolean; Q: TC0086724C);
  procedure dep_00770690(P: TObject);
  function dep_007706BC(P: TObject): Boolean;
  procedure dep_0076C95C;
  procedure dep_0076CB24;
  procedure dep_00770EB4;
  procedure sub_0076DACC(P: TObject);
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
function dep_0040C758(V: Integer): AnsiString; begin Result := ''; end;
procedure TD.dep_00863FD0(const K, V: AnsiString); begin end;
procedure TD.dep_00863A54(V: Integer); begin end;
procedure TS.dep_00770E7C(B: Boolean; Q: TC0086724C); begin end;
procedure TS.dep_00770690(P: TObject); begin end;
function TS.dep_007706BC(P: TObject): Boolean; begin Result := False; end;
procedure TS.dep_0076C95C; begin end;
procedure TS.dep_0076CB24; begin end;
procedure TS.dep_00770EB4; begin end;
procedure TS.sub_0076DACC(P: TObject);
var Q: TC0086724C;
begin
  if (P is TC0086724C) and (F2C0 <> nil) then
  begin
    Q := TC0086724C(P);
    dep_00770E7C(True, Q);
    dep_00770690(P);
    F2C0.dep_00863FD0('ElementHandle', dep_0040C758(Integer(P)));
    F2C0.dep_00863FD0('tag', dep_0040C758(Q.FC));
    F2C0.dep_00863FD0('Status', 'button');
    F2C0.dep_00863FD0('Press', 'd');
    if dep_007706BC(P) and (F2A4 > 0) then
      F2C0.dep_00863FD0('Double', '1')
    else
      F2C0.dep_00863FD0('Double', '0');
    case F370 of
      1: F2C0.dep_00863FD0('key', 'RButton');
      0: F2C0.dep_00863FD0('key', 'LButton');
      2: F2C0.dep_00863FD0('key', 'MButton');
    end;
    if TC0086724C(P).F180 >= 0 then
    begin
      F2C0.dep_00863A54(TC0086724C(P).F180);
      dep_0076C95C;
    end
    else
      dep_0076CB24;
    dep_00770EB4;
  end;
end;
end.
