package dev.fotok.bridge;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/** Specializes the style-only resource table produced by wallpaper-table.py. */
public final class FoTokPaletteTable {
  private static final int TABLE = 0x0002;
  private static final int PACKAGE = 0x0200;
  private static final int TYPE = 0x0201;
  private static final int STYLE_ID = 0x12;
  private static final int TYPE_REFERENCE = 0x01;
  private static final int TYPE_INT_COLOR_ARGB8 = 0x1c;
  private static final int FIRST_PALETTE_ID = 0x0106001d;
  private static final int PALETTE_SIZE = 65;
  private static final int MAP_SIZE = 12;

  private FoTokPaletteTable() {}

  public static void write(InputStream input, OutputStream output, int[] colors)
      throws IOException {
    if (colors != null && colors.length != PALETTE_SIZE) {
      throw new IllegalArgumentException("Expected 65 Material You colors");
    }

    ByteArrayOutputStream stored = colors == null ? null : new ByteArrayOutputStream();
    OutputStream destination = stored == null ? output : stored;
    byte[] buffer = new byte[8192];
    int read;
    while ((read = input.read(buffer)) != -1) {
      destination.write(buffer, 0, read);
    }
    if (stored == null) {
      return;
    }

    byte[] bytes = stored.toByteArray();
    ByteBuffer table = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN);
    require(chunkEnd(table, 0, bytes.length, 12) == bytes.length && u16(table, 0) == TABLE);
    for (int child = u16(table, 2); child < bytes.length;) {
      int end = chunkEnd(table, child, bytes.length, 8);
      if (u16(table, child) == PACKAGE) {
        specializePackage(table, child, end, colors);
      }
      child = end;
    }
    output.write(bytes);
  }

  private static void specializePackage(ByteBuffer table, int start, int end, int[] colors)
      throws IOException {
    int header = u16(table, start + 2);
    require(header >= 284);
    for (int child = start + header; child < end;) {
      int childEnd = chunkEnd(table, child, end, 8);
      if (u16(table, child) == TYPE) {
        require(u16(table, child + 2) >= 20);
        if (table.get(child + 8) == STYLE_ID) {
          specializeStyles(table, child, childEnd, colors);
        }
      }
      child = childEnd;
    }
  }

  private static void specializeStyles(ByteBuffer table, int start, int end, int[] colors)
      throws IOException {
    int header = u16(table, start + 2);
    int count = table.getInt(start + 12);
    int entriesStart = table.getInt(start + 16);
    // The generator emits dense 32-bit offsets and packs retained bags in index order.
    require(table.get(start + 9) == 0 && entriesStart >= header && entriesStart <= end - start
        && count >= 0 && count <= (entriesStart - header) / Integer.BYTES);
    int bag = start + entriesStart;
    for (int index = 0; index < count; index++) {
      int offset = table.getInt(start + header + Integer.BYTES * index);
      if (offset == -1) {
        continue;
      }
      require(offset == bag - (start + entriesStart) && end - bag >= 16);
      int bagHeader = u16(table, bag);
      int memberCount = table.getInt(bag + 12);
      require((u16(table, bag + 2) & 1) != 0 && bagHeader >= 16 && bagHeader <= end - bag
          && memberCount >= 0 && memberCount <= (end - bag - bagHeader) / MAP_SIZE);
      int member = bag + bagHeader;
      for (int i = 0; i < memberCount; i++, member += MAP_SIZE) {
        require(u16(table, member + 4) == 8);
        int colorIndex = table.getInt(member + 8) - FIRST_PALETTE_ID;
        if (table.get(member + 7) == TYPE_REFERENCE && colorIndex >= 0
            && colorIndex < PALETTE_SIZE) {
          table.put(member + 7, (byte) TYPE_INT_COLOR_ARGB8);
          table.putInt(member + 8, colors[colorIndex] | 0xff000000);
        }
      }
      bag = member;
    }
    require(bag == end);
  }

  private static int chunkEnd(ByteBuffer table, int start, int limit, int minHeader)
      throws IOException {
    require(limit - start >= 8);
    int header = u16(table, start + 2);
    int size = table.getInt(start + 4);
    require(header >= minHeader && size >= header && size <= limit - start);
    return start + size;
  }

  private static int u16(ByteBuffer table, int offset) {
    return Short.toUnsignedInt(table.getShort(offset));
  }

  private static void require(boolean valid) throws IOException {
    if (!valid) {
      throw new IOException("Malformed FoTok wallpaper resource table");
    }
  }
}
