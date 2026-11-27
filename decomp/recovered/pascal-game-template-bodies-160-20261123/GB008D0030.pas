unit GB008D0030;
//sym Finalization
interface
type TMsgStyle = record A: Integer; B: Integer; S: string; end;
var
  dep_00905A18: string;
  dep_00905A1C: string;
  dep_00905A20: string;
  dep_00905A24: string;
  dep_00905A28: string;
  dep_00905A2C: string;
  dep_00905A30: string;
  dep_00905A34: string;
  dep_00905C10: string;
  dep_00905C34: TObject;
const
  dep_008FB800: array[0..14] of string = ('', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
  dep_008FB83C: TMsgStyle = (A: 0; B: 0; S: '');
  dep_008FB848: TMsgStyle = (A: 0; B: 0; S: '');
  dep_008FB854: TMsgStyle = (A: 0; B: 0; S: '');
  dep_008FB860: TMsgStyle = (A: 0; B: 0; S: '');
  dep_008FB86C: TMsgStyle = (A: 0; B: 0; S: '');
  dep_008FB878: TMsgStyle = (A: 0; B: 0; S: '');
  dep_008FB884: TMsgStyle = (A: 0; B: 0; S: '');
  dep_008FB890: TMsgStyle = (A: 0; B: 0; S: '');
  dep_008FB89C: TMsgStyle = (A: 0; B: 0; S: '');
procedure dep_008CE778;
procedure dep_008D0000;
procedure sub_008D0030;
implementation
procedure dep_008CE778; begin end;
procedure dep_008D0000; begin end;
procedure sub_008D0030;
begin end;
initialization
finalization
  dep_008CE778;
  dep_00905C34.Free;
  dep_00905C34 := nil;
  dep_008D0000;
end.
