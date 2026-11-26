unit GB00875544;
interface
type TP = record
  Pad: array[0..$103] of Byte;
  F104: Boolean;
end;
TB = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TEv = function(Sender: TObject; P: TP): Boolean of object;
TX = class(TObject)
  Pad: array[0..$B9-5] of Byte;
  FB9: Boolean;
  Pad2: array[0..1] of Byte;
  FBC: TB;
  FC0: TEv;
  procedure dep_004CEC00(var P: TP; C: Pointer; B: Byte);
  procedure sub_00875544(var P: TP; C: Pointer; B: Byte);
end;
procedure dep_004C06C0;
procedure dep_004AFD84(A: Integer; B: Integer); stdcall;
procedure dep_004AFC7C(A: Integer); stdcall;
procedure dep_004AFCDC;
implementation
procedure TX.dep_004CEC00(var P: TP; C: Pointer; B: Byte); begin end;
procedure dep_004C06C0; begin end;
procedure dep_004AFD84(A: Integer; B: Integer); stdcall; begin end;
procedure dep_004AFC7C(A: Integer); stdcall; begin end;
procedure dep_004AFCDC; begin end;
procedure TX.sub_00875544(var P: TP; C: Pointer; B: Byte);
var SA: Pointer absolute Self;
begin
  if not Assigned(FC0) or FC0(Self, P) then begin
    if FB9 and not P.F104 then begin
      if FBC.F8 = 0 then begin
        dep_004C06C0;
        dep_004AFD84(FBC.F8, $1300);
        P.F104 := True;
        try
          dep_004CEC00(P, C, B);
        finally
          P.F104 := False;
          dep_004AFCDC;
        end;
      end;
      dep_004AFC7C(FBC.F8);
    end else
      dep_004CEC00(P, C, B);
  end;
end;
end.
