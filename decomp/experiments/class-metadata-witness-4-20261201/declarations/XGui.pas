unit XGui;

{ Declarations of the native unit XGui (unit name from the IDR unit segment that holds the VMTs; the classes have
  no TypeInfo). Two delayed actions of the GUI manager, both created with TObject.Create and kept in its lists:
    TDelayTimeFree (creation 0x770C21): 04 the remaining delay, a Single that the update 0x770C4C decrements by the
      frame time (fld/fsub/fstp) and compares with 0; 08 the object it frees when the delay runs out (TObject.Free
      0x770C8A; 0x770CDB and 0x770D1F compare it with an object argument);
    TDelayTimeExec (creation 0x77102D): 04 the delay as above (update 0x7711AC); 08 the command string, assigned by
      LStrAsg (0x77104D), compared by name (0x7710EA) and executed (0x771154); a managed field, as the native
      InitTable shows.
  The freed object is declared as TObject (the list holds any object). Methods are outside this description. }

interface

type
  TDelayTimeExec = class(TObject)
  private
    FDelay: Single;
    FCommand: string;
  end;

  TDelayTimeFree = class(TObject)
  private
    FDelay: Single;
    FObject: TObject;
  end;

implementation

end.
