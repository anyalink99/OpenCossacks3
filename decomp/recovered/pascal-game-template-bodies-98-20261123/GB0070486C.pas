unit GB0070486C;
interface
type TM = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  procedure dep_00863A38(const S: AnsiString);
  procedure dep_00863984;
  procedure dep_00863AF4(N: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$2CC-5] of Byte;
  F2CC: TM;
  procedure Outer;
end;
implementation
procedure TM.dep_00863A38(const S: AnsiString); begin end;
procedure TM.dep_00863984; begin end;
procedure TM.dep_00863AF4(N: Integer); begin end;
procedure TX.Outer;
  procedure sub_0070486C(S: AnsiString);
  var N: Integer;
  begin
    try
      if (F2CC <> nil) and (S <> '') then
      begin
        N := F2CC.FC;
        F2CC.dep_00863A38(S);
        F2CC.dep_00863984;
        F2CC.dep_00863AF4(N);
      end;
    except
    end;
  end;
begin
  sub_0070486C('');
end;
end.
