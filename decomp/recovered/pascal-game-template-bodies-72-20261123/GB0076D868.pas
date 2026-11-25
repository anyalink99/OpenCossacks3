//keep ["TC0086724C"]
unit GB0076D868;
interface
type
TG = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$180-$10-1] of Byte;
  F180: Integer;
end;
TC0086724C = class(TG)
end;
TP2C0 = class(TObject)
  procedure dep_00863FD0(const Name, Value: AnsiString);
  procedure dep_00863A54(I: Integer);
end;
TV0076D868 = class(TObject)
  Pad0: array[0..$2A4-5] of Byte;
  F2A4: Integer;
  Pad1: array[0..$2C0-$2A8-1] of Byte;
  F2C0: TP2C0;
  Pad2: array[0..$370-$2C4-1] of Byte;
  F370: Byte;
  procedure dep_00770E7C(K: Byte; U: TC0086724C);
  function dep_007706BC(O: TG): Boolean;
  procedure dep_0076C95C;
  procedure dep_0076CC74;
  procedure dep_00770EB4;
  procedure Click(O: TG);
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
procedure TP2C0.dep_00863FD0(const Name, Value: AnsiString); begin end;
procedure TP2C0.dep_00863A54(I: Integer); begin end;
procedure TV0076D868.dep_00770E7C(K: Byte; U: TC0086724C); begin end;
function TV0076D868.dep_007706BC(O: TG): Boolean; begin Result := False; end;
procedure TV0076D868.dep_0076C95C; begin end;
procedure TV0076D868.dep_0076CC74; begin end;
procedure TV0076D868.dep_00770EB4; begin end;
function dep_0040C758(V: Integer): AnsiString; begin Result := ''; end;
procedure TV0076D868.Click(O: TG);
var U: TC0086724C;
begin
  if (O is TC0086724C) and (F2C0 <> nil) then begin
    U := TC0086724C(O);
    dep_00770E7C(2, U);
    F2C0.dep_00863FD0('ElementHandle', dep_0040C758(Integer(O)));
    F2C0.dep_00863FD0('tag', dep_0040C758(U.FC));
    F2C0.dep_00863FD0('Status', 'button');
    F2C0.dep_00863FD0('Press', 'u');
    if dep_007706BC(O) and (F2A4 > 1) then
      F2C0.dep_00863FD0('Double', '1')
    else
      F2C0.dep_00863FD0('Double', '0');
    case F370 of
      1: F2C0.dep_00863FD0('key', 'RButton');
      0: F2C0.dep_00863FD0('key', 'LButton');
      2: F2C0.dep_00863FD0('key', 'MButton');
    end;
    if O.F180 >= 0 then begin
      F2C0.dep_00863A54(O.F180);
      dep_0076C95C;
    end else
      dep_0076CC74;
    dep_00770EB4;
  end;
end;
end.
