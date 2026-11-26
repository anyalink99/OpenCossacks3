//@TS.sub_00529294
unit GB00529294;
interface
type
TQ = packed record
  F0: Byte;
  F1: Byte;
  Pad: array[2..$C] of Byte;
  FD: Integer;
end;
TS = class(TObject)
  function sub_00529294(P: Pointer; var Q: TQ; B: Byte): Boolean;
end;
procedure dep_0051B584(var Q: TQ; B: Byte);
procedure dep_0051B4DC(var R: Integer; V: Integer);
function dep_00520830(P: Pointer): Integer;
implementation
procedure dep_0051B584(var Q: TQ; B: Byte); begin end;
procedure dep_0051B4DC(var R: Integer; V: Integer); begin end;
function dep_00520830(P: Pointer): Integer; begin Result := 0; end;
function TS.sub_00529294(P: Pointer; var Q: TQ; B: Byte): Boolean;
begin
  Result := False;
  if P <> nil then begin
    dep_0051B584(Q, 3);
    Q.F1 := B;
    dep_0051B4DC(Q.FD, dep_00520830(P));
    Result := True;
  end;
end;
end.
