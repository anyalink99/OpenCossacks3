# Variant values, conversions and error handling

The recovered routines come from official Delphi 7 Variants.pas. The carrier
name VariantView98af allows the Delphi compiler to continue using its own
implicit Variants unit for generated conversions. Only the unit declaration
has changed. The selected routines preserve their existing Variant and
TVarData ABI, tag widths, managed string/interface ownership and cleanup.

The native Delphi runtime retains the Variant callback table, the deep-clear
and WideString conversion delegates, the custom-variant registry/lock and
the OLEAUT32 procedure slots. The selected setters and converters use those
native owners through their original calls. The carrier startup and its
alternative runtime storage stay outside the mixed image.

Edit VariantView98af.pas and reproduce the exact proof using
decomp/experiments/fast-script-98af/verify.py through a shared claim.
For an intentional change, build the mixed EXE as described in CONTRIBUTING.md
and exercise the selected tagged-value conversion or custom registry path
with owned values. An edited EXE and runtime fixtures remain pending.
