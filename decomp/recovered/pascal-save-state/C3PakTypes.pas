unit C3PakTypes;
interface
uses Classes;
type
 TPakEntry=record Name:AnsiString;Reserved:Integer;Offset,Size:Int64;Stream:TStream;Flags:Integer;end;
 TPakEntries=array of TPakEntry;
 TPakDiskEntry=record Offset,Size:Int64;NameLength,Flags:Integer;end;
 TPakHeader=record Magic:array[0..3]of AnsiChar;Mode:Integer;TableOffset,Count:Int64;end;
implementation end.
