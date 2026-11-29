unit GB0056DA34_P7;
{$G+}
interface
uses GC0056DA34_P7;
type
  TOSWSoundManager = class(TObject)
    FUnknown04: array[$04..$3F] of Byte;
    FEnvironment: Byte;          { +$40: reverb environment preset index }
    FUnknown41: array[$41..$83] of Byte;
    procedure sub_005158B0; virtual; abstract;
    procedure sub_005158B4; virtual; abstract;
    procedure sub_005158BC; virtual; abstract;
    procedure sub_00515968; virtual; abstract;
    procedure sub_005159BC; virtual; abstract;
    procedure sub_00515A68; virtual; abstract;
    procedure sub_00516030; virtual; abstract;
    procedure sub_00516034; virtual; abstract;
    procedure sub_00516038; virtual; abstract;
    procedure sub_00516040; virtual; abstract;
    procedure sub_00516590; virtual; abstract;
    procedure sub_00516594; virtual; abstract;
    procedure sub_0051659C; virtual; abstract;
    procedure sub_005161C8; virtual; abstract;
    procedure sub_005161C0; virtual; abstract;
    procedure sub_005161C4; virtual; abstract;
    constructor Create; virtual; abstract;
    procedure sub_005161CC; virtual; abstract;
    procedure sub_005165A4; virtual; abstract;
    procedure sub_005165A8; virtual; abstract;
    procedure sub_00516748; virtual; abstract;
    procedure sub_00516798; virtual; abstract;
    function sub_005167A8: Boolean; virtual; abstract;
    procedure sub_005167AC; virtual; abstract;
    procedure sub_005167B0; virtual; abstract;
    procedure sub_005167B4; virtual; abstract;
  end;

  TOSWSMFMOD = class(TOSWSoundManager)
    FActive: Boolean;            { +$84 }
    FReverbAvailable: Boolean;   { +$85, returned by the slot-22 override }
    { slot 8: apply the selected reverb environment }
    procedure sub_00516038; override;
  end;

implementation

procedure TOSWSMFMOD.sub_00516038;
begin
  if FActive and sub_005167A8 then
    case FEnvironment of
      0: dep_00903388(dep_008F6330);
      1: dep_00903388(dep_008F63A8);
      2: dep_00903388(dep_008F6420);
      3: dep_00903388(dep_008F6498);
      4: dep_00903388(dep_008F6510);
      5: dep_00903388(dep_008F6588);
      6: dep_00903388(dep_008F6600);
      7: dep_00903388(dep_008F6678);
      8: dep_00903388(dep_008F66F0);
      9: dep_00903388(dep_008F6768);
      10: dep_00903388(dep_008F67E0);
      11: dep_00903388(dep_008F6858);
      12: dep_00903388(dep_008F68D0);
      13: dep_00903388(dep_008F6948);
      14: dep_00903388(dep_008F69C0);
      15: dep_00903388(dep_008F6A38);
      16: dep_00903388(dep_008F6AB0);
      17: dep_00903388(dep_008F6B28);
      18: dep_00903388(dep_008F6BA0);
      19: dep_00903388(dep_008F6C18);
      20: dep_00903388(dep_008F6C90);
      21: dep_00903388(dep_008F6D08);
      22: dep_00903388(dep_008F6D80);
      23: dep_00903388(dep_008F6DF8);
      24: dep_00903388(dep_008F6E70);
      25: dep_00903388(dep_008F6EE8);
    end;
end;

end.
