unit GB00582700;
interface
type
TT = class(TObject)
  procedure dep_004EC794(P: TObject);
  procedure dep_004ECB24(P: TObject);
end;
TP = class(TObject)
  procedure Outer;
end;
procedure dep_004AFC6C(Mode: Cardinal); stdcall;
procedure dep_004AFDFC(S, T: Single); stdcall;
procedure dep_004AFE94(X, Y, Z: Single); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
procedure TT.dep_004EC794(P: TObject); begin end;
procedure TT.dep_004ECB24(P: TObject); begin end;
procedure dep_004AFC6C(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFDFC(S, T: Single); stdcall; begin end;
procedure dep_004AFE94(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TP.Outer;
var SA: Pointer absolute Self;
  procedure sub_00582700(T: TT; S, W, H: Single);
  begin
    T.dep_004EC794(Self);
    dep_004AFC6C(7);
    dep_004AFDFC(0, 0);
    dep_004AFE94(-S * W, -S * H, 0);
    dep_004AFDFC(1, 0);
    dep_004AFE94(S * W, -S * H, 0);
    dep_004AFDFC(1, 1);
    dep_004AFE94(S * W, S * H, 0);
    dep_004AFDFC(0, 1);
    dep_004AFE94(-S * W, S * H, 0);
    dep_004AFCD4;
    T.dep_004ECB24(Self);
  end;
begin
  sub_00582700(nil, 0, 0, 0);
end;
end.
