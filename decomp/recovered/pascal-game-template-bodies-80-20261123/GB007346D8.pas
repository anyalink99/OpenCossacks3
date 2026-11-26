unit GB007346D8;
//M TX.sub_007346D8
interface
type
TA = class(TObject)
  Pad0: array[0..$15C-$4-1] of Byte;
  F15C: Boolean;
  procedure dep_007BDEF8(V: Integer);
  procedure dep_007BDE58(S: Single);
  procedure dep_007BDE80(S: Single);
  procedure dep_007BDEA8(S: Single);
  procedure dep_007BDED0(S: Single);
end;
TP = class(TObject)
  function dep_005B40A8: Integer;
  function dep_005B4148: Single;
end;
TX = class(TObject)
  procedure dep_00734250(P: TP; var A: TA; var B: TObject);
  function sub_007346D8(P: TP): Boolean;
end;
implementation
procedure TA.dep_007BDEF8(V: Integer); begin end;
procedure TA.dep_007BDE58(S: Single); begin end;
procedure TA.dep_007BDE80(S: Single); begin end;
procedure TA.dep_007BDEA8(S: Single); begin end;
procedure TA.dep_007BDED0(S: Single); begin end;
function TP.dep_005B40A8: Integer; begin Result := 0; end;
function TP.dep_005B4148: Single; begin Result := 0; end;
procedure TX.dep_00734250(P: TP; var A: TA; var B: TObject); begin end;
function TX.sub_007346D8(P: TP): Boolean;
var A: TA; B: TObject;
begin
  Result := False;
  dep_00734250(P, A, B);
  if A <> nil then begin
    A.dep_007BDEF8(P.dep_005B40A8);
    A.dep_007BDE58(P.dep_005B4148);
    A.dep_007BDE80(P.dep_005B4148);
    A.dep_007BDEA8(P.dep_005B4148);
    A.dep_007BDED0(P.dep_005B4148);
    A.F15C := False;
    Result := True;
  end;
end;
end.
