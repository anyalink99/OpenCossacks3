unit GB004D30A4_JPG;

{ jpeg.EmitMessage (Delphi 7 jpeg.pas, text unchanged): the empty emit_message
  callback of the unit's jpeg_std_error record (its cell is DATA 0x8F4E30). }

interface

type
  j_common_ptr = Pointer;               { jpeg.pas: ^jpeg_common_struct; the body does not use it }

procedure EmitMessage(cinfo: j_common_ptr; msg_level: Integer);

implementation

procedure EmitMessage(cinfo: j_common_ptr; msg_level: Integer); {$IFDEF LINUX} cdecl; export; {$ENDIF}
begin
  //!!
end;

end.
