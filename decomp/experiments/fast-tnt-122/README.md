# Tnt Unicode122: native Windows-version boundaries and text operations

13 original editable Pascal bodies, 1168 indexed bytes and 58 owned finally bytes.
Source remains the unchanged Tnt Unicode2.3.0 package in pascal-fast-tnt-112.
The mixed-build layer compiles that package and installs only the selected exact bodies.

Text output/extent, edit/combo selection and control creation retain original API
signatures and managed WideString ownership. Version flags retain original storage
and startup; their addresses are independently tied to GetVersionExA fields and the
complete four-flag source initialization chain. Existing proven RTL/VCL source APIs
are reused. The inline-empty-string runtime intrinsic has zero source credit.

Native VMT/RTTI, UI handles, application objects, runtime and data initialization
remain dependencies; this batch does not establish standalone startup or owning
allocation for borrowed views. Further work should close the Supports/GetInterface
and string-list boundaries rather than infer identities from caller operands.

Reproduce: python tools/recovery.py run --claim CLAIM -- python decomp/experiments/fast-tnt-122/verify.py
Edit the original Tnt methods, update their exact bindings, then build the full
recovered project through the aggregate route in CONTRIBUTING.md. Intentional UI
or string behavior edits require owned runtime fixtures. Source-edit/runtime stages
remain pending; this checkpoint proves original behavior only by exact image bytes.
