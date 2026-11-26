unit GB007D060C;
//sym Finalization
//keepname @sub_007D060C
interface
procedure sub_007D060C;
var
  dep_008FA5D4, dep_008FA5D8, dep_008FA5DC, dep_008FA5E0, dep_009051E8, dep_009051EC: TObject;
implementation
procedure sub_007D060C;
begin end;
initialization
finalization
  dep_008FA5D4.Free;
  dep_008FA5D4 := nil;
  dep_009051EC.Free;
  dep_009051EC := nil;
  dep_009051E8.Free;
  dep_009051E8 := nil;
  dep_008FA5D8.Free;
  dep_008FA5D8 := nil;
  dep_008FA5DC.Free;
  dep_008FA5DC := nil;
  dep_008FA5E0.Free;
  dep_008FA5E0 := nil;
end.
