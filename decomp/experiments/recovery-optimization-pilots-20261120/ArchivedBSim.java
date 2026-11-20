// Generate Ghidra BSim vectors for a small blinded, read-only archive pilot.
import generic.lsh.vector.LSHVector;
import generic.lsh.vector.VectorCompare;
import generic.lsh.vector.WeightedLSHCosineVectorFactory;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileOptions;
import ghidra.app.decompiler.signature.SignatureResult;
import ghidra.app.script.GhidraScript;
import ghidra.features.bsim.query.GenSignatures;
import ghidra.program.model.listing.Function;
import ghidra.util.xml.SpecXmlUtils;
import ghidra.xml.NonThreadedXmlPullParserImpl;
import java.io.InputStream;
import java.io.PrintWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.Map;

public class ArchivedBSim extends GhidraScript {
    @Override
    protected void run() throws Exception {
        Path folder = Path.of(getScriptArgs()[0]);
        String name = currentProgram.getName();
        Path entries = folder.resolve(name + ".tsv");
        var factory = new WeightedLSHCosineVectorFactory();
        var id = currentProgram.getLanguageID();
        try (InputStream stream = GenSignatures.getWeightsFile(id, id).getInputStream()) {
            var parser = new NonThreadedXmlPullParserImpl(
                stream, "BSim weights", SpecXmlUtils.getXmlHandler(), false);
            factory.readWeights(parser);
        }
        DecompInterface decompiler = new DecompInterface();
        try {
            decompiler.setOptions(new DecompileOptions());
            decompiler.toggleSyntaxTree(false);
            decompiler.setSignatureSettings(factory.getSettings());
            if (!decompiler.openProgram(currentProgram)) {
                throw new IllegalStateException(decompiler.getLastMessage());
            }
            try (PrintWriter out = new PrintWriter(Files.newBufferedWriter(folder.resolve(name + ".vectors")))) {
                for (String line : Files.readAllLines(entries)) {
                    String[] fields = line.split("\t");
                    var va = toAddr(fields[1]);
                    Function function = getFunctionAt(va);
                    if (function == null) {
                        disassemble(va);
                        function = createFunction(va, null);
                    }
                    if (function == null) {
                        continue;
                    }
                    SignatureResult result = decompiler.generateSignatures(function, false, 10, monitor);
                    if (result != null && result.features != null && result.features.length > 0) {
                        out.println(fields[0] + "\t" + factory.buildVector(result.features).saveSQL());
                    }
                }
                if (out.checkError()) {
                    throw new IllegalStateException("Could not write vector output");
                }
            }
        } finally {
            decompiler.dispose();
        }
        Path reference = folder.resolve("reference.dll.vectors");
        Path query = folder.resolve("query.dll.vectors");
        if (Files.exists(reference) && Files.exists(query)) {
            Map<String, LSHVector> corpus = new LinkedHashMap<>();
            for (String line : Files.readAllLines(reference)) {
                String[] fields = line.split("\t", 2);
                corpus.put(fields[0], factory.restoreVectorFromSql(fields[1]));
            }
            try (PrintWriter out = new PrintWriter(Files.newBufferedWriter(folder.resolve("scores.tsv")))) {
                for (String line : Files.readAllLines(query)) {
                    String[] fields = line.split("\t", 2);
                    LSHVector needle = factory.restoreVectorFromSql(fields[1]);
                    for (var candidate : corpus.entrySet()) {
                        double similarity = needle.compare(candidate.getValue(), new VectorCompare());
                        out.println(fields[0] + "\t" + candidate.getKey() + "\t" + similarity);
                    }
                }
            }
        }
    }
}
