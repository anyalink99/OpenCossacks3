# FastcodeCPUID vendor detection (source revision, no byte credit)

`FastcodeCPUID.pas` is the round-136 unit GB004131F8 unchanged except for the unit name (FastcodeCPUID, evidenced by
PACKAGEINFO) and the vendor table, now the typed constant `VendorIDString` (11 x string[12]: '', AuthenticAMD,
CentaurHauls, CyrixInstead, GenuineIntel, GenuineTMx86, NexGenDriven, RiseRiseRise, 'UMC UMC UMC ', 'Geode by NSC',
'SiS SiS SiS'). The identifier is not evidenced (owner decision Q-DATA9-1). Remaining boundaries: the CPUID routine
0x4131DC and the vendor variable 0x8FF9C4 (BSS) as round 136's `dep_<VA>`. Behavior and source-edit tests: pending.
