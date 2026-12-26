import dev.fotok.bridge.FoTokSettingsSnapshot;
import java.nio.file.Files;
import java.nio.file.Path;

/** Runs with java -ea and a temporary directory supplied by the test runner. */
public final class FoTokSettingsSnapshotTest {
  public static void main(String[] args) throws Exception {
    Path root = Path.of(args[0]);
    Path prefs = Files.createDirectory(root.resolve("shared_prefs"));
    Path output = Files.createDirectory(root.resolve("no_backup"));
    Path snapshot = output.resolve("fotok-before-48.4.2.xml");
    Path source = prefs.resolve("fotok.xml");
    FoTokSettingsSnapshot.save(root.toString(), output.toFile());
    assert !Files.exists(snapshot);
    Files.writeString(source, "<map/>");
    FoTokSettingsSnapshot.save(root.toString(), output.toFile());
    assert Files.readString(snapshot).equals("<map/>");
    Files.writeString(source, "changed");
    FoTokSettingsSnapshot.save(root.toString(), output.toFile());
    assert Files.readString(snapshot).equals("<map/>");
    Files.delete(snapshot);
    Files.writeString(prefs.resolve("fotok.xml.bak"), "previous");
    FoTokSettingsSnapshot.save(root.toString(), output.toFile());
    assert Files.readString(snapshot).equals("previous");
    assert Files.readString(source).equals("changed");
  }
}
