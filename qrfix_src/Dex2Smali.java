import brut.androlib.src.SmaliDecoder;
import java.io.File;

public class Dex2Smali {
    public static void main(String[] args) throws Exception {
        File dexFile = new File(args[0]);
        File outDir = new File(args[1]);
        outDir.mkdirs();
        SmaliDecoder.decode(dexFile, outDir, "classes.dex", false, 24);
        System.out.println("DISASSEMBLE-OK -> " + outDir.getAbsolutePath());
    }
}
