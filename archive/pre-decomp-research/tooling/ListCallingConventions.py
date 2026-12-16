# -*- coding: utf-8 -*-
# Probe: list calling conventions available in this program.
# @category Cossacks
# @runtime Jython

cs = currentProgram.getCompilerSpec()
print("Default convention: {}".format(cs.getDefaultCallingConvention()))
print()
print("All conventions:")
for name in cs.getCallingConventionNames():
    cc = cs.getCallingConvention(name)
    print("  {!r}".format(name))
    if cc is not None:
        print("     stack-shift: {}, has-this: {}".format(
            cc.getStackshift(), cc.hasThisPointer()))
