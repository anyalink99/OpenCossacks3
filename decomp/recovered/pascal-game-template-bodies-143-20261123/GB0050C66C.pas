unit GB0050C66C;
interface
type
  TBm = class(TObject)
    procedure dep_004C26F8(V: Integer);
    procedure dep_004C272C(V: Integer);
  end;
  TC0050B874 = class(TObject)
    constructor dep_0050B8D4(N: Integer);
    procedure dep_0050B918(N: Integer);
  end;
  TX = class(TObject)
    Pad0: array[0..$100-5] of Byte;
    F100: Byte;
    Pad1: array[0..$108-$101-1] of Byte;
    F108: Integer;
    F10C: Integer;
    Pad2: array[0..$124-$110-1] of Byte;
    F124: Boolean;
    procedure dep_0050C26C(A: TBm; var R: Integer);
    procedure sub_0050C66C(A: TBm; var R: Integer);
  end;
implementation
procedure TBm.dep_004C26F8(V: Integer); begin end;
procedure TBm.dep_004C272C(V: Integer); begin end;
constructor TC0050B874.dep_0050B8D4(N: Integer); begin end;
procedure TC0050B874.dep_0050B918(N: Integer); begin end;
procedure TX.dep_0050C26C(A: TBm; var R: Integer); begin end;
procedure TX.sub_0050C66C(A: TBm; var R: Integer);
var
  L: TC0050B874;
  B: Integer;

  procedure dep_0050C3DC(X, Y, S: Integer; L: TC0050B874);
  begin
    F10C := X + Y + S;
    A.dep_004C26F8(S);
  end;

begin
  if F124 then
  begin
    dep_0050C26C(A, R);
    Exit;
  end;
  B := 1 shl F108;
  A.dep_004C26F8(B);
  A.dep_004C272C(B);
  R := $190A;
  L := TC0050B874.dep_0050B8D4(F10C);
  try
    case F100 of
      0: dep_0050C3DC(0, 0, B, L);
      1:
        begin
          B := B div 2;
          dep_0050C3DC(0, 0, B, L);
          L.dep_0050B918(F10C + 1);
          dep_0050C3DC(B, 0, B, L);
          L.dep_0050B918(F10C + 2);
          dep_0050C3DC(0, B, B, L);
          L.dep_0050B918(F10C + 3);
          dep_0050C3DC(B, B, B, L);
        end;
    end;
  finally
    L.Free;
  end;
end;

end.
