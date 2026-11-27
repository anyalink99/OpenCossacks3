unit GB004C1484;
interface
type
TP = procedure(N: Integer; P: Pointer); stdcall;
TQ = class(TObject)
  destructor Destroy; override;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Boolean;
  Pad: array[0..2] of Byte;
  F10: TQ;
  F14: Boolean;
  F15: Boolean;
  procedure sub_004C1484;
end;
var
  dep_008F4D28: Boolean;
  dep_008FCA20: ^Integer;
procedure dep_004AFBB4; stdcall;
procedure dep_004B0304; stdcall;
implementation
destructor TQ.Destroy; begin end;
procedure dep_004AFBB4; stdcall; begin end;
procedure dep_004B0304; stdcall; begin end;
procedure TX.sub_004C1484;
begin
  dep_004AFBB4;
  if (F10 <> nil) and not F14 then F10.Destroy;
  if not dep_008F4D28 then TP(dep_008FCA20^ + 0)(1, @F8);
  dep_004B0304;
  F8 := 0;
  F14 := False;
  F10 := nil;
  FC := False;
  F15 := False;
end;
end.
