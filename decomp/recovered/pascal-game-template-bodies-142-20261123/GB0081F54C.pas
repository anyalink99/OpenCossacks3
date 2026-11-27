unit GB0081F54C;
interface
type
TNotifyEvent = procedure(Sender: TObject) of object;
TB = class(TObject)
  procedure dep_0089E038(O: TObject);
end;
TA = class(TObject)
  Pad: array[4..$C3] of Byte;
  FC4: TB;
end;
TR = record
  Pad: array[0..$7F] of Byte;
  F80: Double;
  F88: Double;
  Pad2: array[$90..$97] of Byte;
  F98: Integer;
end;
PR = ^TR;
TX = class(TObject)
  F4: TA;
  F8: TObject;
  FC: PR;
  Pad: array[$10..$2B] of Byte;
  F2C: TObject;
  Pad2: array[$30..$67] of Byte;
  F68: TNotifyEvent;
  procedure dep_0081FAA0(B: Boolean);
  procedure dep_0081FB94;
  function dep_00820028: Boolean;
  destructor Destroy; override;
end;
implementation
procedure TB.dep_0089E038(O: TObject); begin end;
procedure TX.dep_0081FAA0(B: Boolean); begin end;
procedure TX.dep_0081FB94; begin end;
function TX.dep_00820028: Boolean; begin Result := False; end;
destructor TX.Destroy;
begin
  if Assigned(F68) then F68(Self);
  FC.F98 := 0;
  dep_0081FAA0(True);
  F8.Destroy;
  FC.F80 := 0;
  FC.F88 := 0;
  dep_0081FB94;
  F2C.Destroy;
  if dep_00820028 then F4.FC4.dep_0089E038(Self);
  inherited Destroy;
end;
end.
