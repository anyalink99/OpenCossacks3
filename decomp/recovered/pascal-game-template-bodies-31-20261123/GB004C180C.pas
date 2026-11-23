unit GB004C180C;
interface
type TD004C1184 = class(TObject) constructor dep_004C1184; end; TD004C1184C = class of TD004C1184;
type
TV004C180C = class;
TV004C180C = class(TObject)
  procedure dep_004C17D8(P0: Integer; P1: TObject);
  function sub_004C180C(A: Integer; B: Integer; S0: Integer; S1: Integer): Integer;
end;
var dep_004BF754: TD004C1184C;
procedure dep_004C10EC(P0: TObject; P1: Integer);
procedure dep_004C10FC(P0: TObject; P1: Integer);
procedure dep_004C110C(P0: TObject; P1: Integer);
implementation
constructor TD004C1184.dep_004C1184;
begin end;
procedure TV004C180C.dep_004C17D8(P0: Integer; P1: TObject);
begin end;
procedure dep_004C10EC(P0: TObject; P1: Integer);
begin end;
procedure dep_004C10FC(P0: TObject; P1: Integer);
begin end;
procedure dep_004C110C(P0: TObject; P1: Integer);
begin end;
function TV004C180C.sub_004C180C(A: Integer; B: Integer; S0: Integer; S1: Integer): Integer;
var L0: TD004C1184;
begin
  L0 := dep_004BF754.dep_004C1184;
  dep_004C10EC(L0, B);
  dep_004C10FC(L0, S0);
  dep_004C110C(L0, S1);
  dep_004C17D8(A, L0);
  Result := Integer(L0);
end;
end.
