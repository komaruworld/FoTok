package dev.fotok.bridge;

import android.graphics.Bitmap;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/** Streaming GIF89a encoder with an adaptive per-frame palette and error diffusion. */
final class FoTokGifEncoder {
  private static final int CLEAR_CODE = 256;
  private static final int END_CODE = 257;
  private static final int LITERALS_PER_RESET = 200;
  private static final int PALETTE_SIZE = 256;

  private final int height;
  private final OutputStream output;
  private final int width;

  FoTokGifEncoder(OutputStream output, int width, int height) throws IOException {
    this.output = output;
    this.width = width;
    this.height = height;
    writeHeader();
  }

  public void addFrame(Bitmap bitmap, int durationMs) throws IOException {
    int[] pixels = new int[width * height];
    bitmap.getPixels(pixels, 0, width, 0, 0, width, height);
    Palette palette = Palette.create(pixels);

    writeGraphicControlExtension(durationMs);
    output.write(0x2c);
    writeLittleEndian(0);
    writeLittleEndian(0);
    writeLittleEndian(width);
    writeLittleEndian(height);
    output.write(0x87);
    writePalette(palette.colors());
    output.write(8);
    writeImageData(palette.map(pixels, width, height));
  }

  public void finish() throws IOException {
    output.write(0x3b);
    output.flush();
  }

  private void writeGraphicControlExtension(int durationMs) throws IOException {
    output.write(0x21);
    output.write(0xf9);
    output.write(4);
    output.write(0x05);
    writeLittleEndian(Math.max(2, Math.min(durationMs / 10, 0xffff)));
    output.write(0);
    output.write(0);
  }

  private void writeHeader() throws IOException {
    output.write("GIF89a".getBytes(StandardCharsets.US_ASCII));
    writeLittleEndian(width);
    writeLittleEndian(height);
    output.write(0x70);
    output.write(0);
    output.write(0);

    output.write(0x21);
    output.write(0xff);
    output.write(11);
    output.write("NETSCAPE2.0".getBytes(StandardCharsets.US_ASCII));
    output.write(3);
    output.write(1);
    writeLittleEndian(0);
    output.write(0);
  }

  private void writeImageData(byte[] indices) throws IOException {
    BitWriter bits = new BitWriter();
    bits.write(CLEAR_CODE, 9);
    int literalsSinceReset = 0;
    for (byte index : indices) {
      if (literalsSinceReset == LITERALS_PER_RESET) {
        bits.write(CLEAR_CODE, 9);
        literalsSinceReset = 0;
      }
      bits.write(index & 0xff, 9);
      literalsSinceReset++;
    }
    bits.write(END_CODE, 9);
    byte[] compressed = bits.finish();
    int offset = 0;
    while (offset < compressed.length) {
      int count = Math.min(255, compressed.length - offset);
      output.write(count);
      output.write(compressed, offset, count);
      offset += count;
    }
    output.write(0);
  }

  private void writeLittleEndian(int value) throws IOException {
    output.write(value & 0xff);
    output.write((value >>> 8) & 0xff);
  }

  private void writePalette(int[] colors) throws IOException {
    for (int color : colors) {
      output.write((color >>> 16) & 0xff);
      output.write((color >>> 8) & 0xff);
      output.write(color & 0xff);
    }
  }

  private static int clamp(int value) {
    return Math.max(0, Math.min(value, 255));
  }

  private static int divideError(int value) {
    return value >= 0 ? (value + 8) / 16 : (value - 8) / 16;
  }

  private static final class BitWriter {
    private final ByteArrayOutputStream bytes = new ByteArrayOutputStream();
    private int bitCount;
    private int buffer;

    BitWriter() {}

    public byte[] finish() {
      if (bitCount > 0) {
        bytes.write(buffer & 0xff);
      }
      return bytes.toByteArray();
    }

    public void write(int value, int width) {
      buffer |= value << bitCount;
      bitCount += width;
      while (bitCount >= 8) {
        bytes.write(buffer & 0xff);
        buffer >>>= 8;
        bitCount -= 8;
      }
    }
  }

  private static final class ColorBox {
    private final List<ColorPoint> points;
    private int blueMax;
    private int blueMin;
    private int greenMax;
    private int greenMin;
    private int redMax;
    private int redMin;
    private long weight;

    ColorBox(List<ColorPoint> points) {
      this.points = points;
      updateBounds();
    }

    public int averageColor() {
      long red = 0;
      long green = 0;
      long blue = 0;
      for (ColorPoint point : points) {
        red += (long) point.red * point.count;
        green += (long) point.green * point.count;
        blue += (long) point.blue * point.count;
      }
      int averagedRed = (int) (red / weight);
      int averagedGreen = (int) (green / weight);
      int averagedBlue = (int) (blue / weight);
      return 0xff000000 | averagedRed << 16 | averagedGreen << 8 | averagedBlue;
    }

    public boolean canSplit() {
      return points.size() > 1 && (redMax > redMin || greenMax > greenMin || blueMax > blueMin);
    }

    public long score() {
      int range = Math.max(redMax - redMin, Math.max(greenMax - greenMin, blueMax - blueMin));
      return weight * (range + 1L);
    }

    public ColorBox[] split() {
      int redRange = redMax - redMin;
      int greenRange = greenMax - greenMin;
      int blueRange = blueMax - blueMin;
      int channel;
      if (redRange >= greenRange && redRange >= blueRange) {
        channel = 0;
      } else if (greenRange >= blueRange) {
        channel = 1;
      } else {
        channel = 2;
      }
      int minimum = channel == 0 ? redMin : channel == 1 ? greenMin : blueMin;
      int maximum = channel == 0 ? redMax : channel == 1 ? greenMax : blueMax;

      long[] weights = new long[256];
      for (ColorPoint point : points) {
        weights[point.channel(channel)] += point.count;
      }
      long target = (weight + 1) / 2;
      long cumulative = 0;
      int threshold = minimum;
      for (int value = minimum; value < maximum; value++) {
        cumulative += weights[value];
        threshold = value;
        if (cumulative >= target) {
          break;
        }
      }

      List<ColorPoint> lower = new ArrayList<>();
      List<ColorPoint> upper = new ArrayList<>();
      for (ColorPoint point : points) {
        if (point.channel(channel) <= threshold) {
          lower.add(point);
        } else {
          upper.add(point);
        }
      }
      if (lower.isEmpty() || upper.isEmpty()) {
        return null;
      }
      return new ColorBox[] {new ColorBox(lower), new ColorBox(upper)};
    }

    private void updateBounds() {
      redMin = greenMin = blueMin = 255;
      redMax = greenMax = blueMax = 0;
      weight = 0;
      for (ColorPoint point : points) {
        redMin = Math.min(redMin, point.red);
        redMax = Math.max(redMax, point.red);
        greenMin = Math.min(greenMin, point.green);
        greenMax = Math.max(greenMax, point.green);
        blueMin = Math.min(blueMin, point.blue);
        blueMax = Math.max(blueMax, point.blue);
        weight += point.count;
      }
    }
  }

  private static final class ColorPoint {
    private final int blue;
    private final int count;
    private final int green;
    private final int red;

    ColorPoint(int red, int green, int blue, int count) {
      this.red = red;
      this.green = green;
      this.blue = blue;
      this.count = count;
    }

    public int channel(int channel) {
      if (channel == 0) {
        return red;
      }
      if (channel == 1) {
        return green;
      }
      return blue;
    }
  }

  private static final class Palette {
    private static final int ALPHA_THRESHOLD = 128;
    private static final int HISTOGRAM_SIZE = 32 * 32 * 32;
    private static final int MAX_OPAQUE_COLORS = PALETTE_SIZE - 1;

    private final int colorCount;
    private final int[] colors;

    Palette(int[] colors, int colorCount) {
      this.colors = colors;
      this.colorCount = colorCount;
    }

    public static Palette create(int[] pixels) {
      int[] counts = new int[HISTOGRAM_SIZE];
      long[] redSums = new long[HISTOGRAM_SIZE];
      long[] greenSums = new long[HISTOGRAM_SIZE];
      long[] blueSums = new long[HISTOGRAM_SIZE];
      for (int pixel : pixels) {
        if (((pixel >>> 24) & 0xff) < ALPHA_THRESHOLD) {
          continue;
        }
        int red = (pixel >>> 16) & 0xff;
        int green = (pixel >>> 8) & 0xff;
        int blue = pixel & 0xff;
        int key = histogramKey(red, green, blue);
        counts[key]++;
        redSums[key] += red;
        greenSums[key] += green;
        blueSums[key] += blue;
      }

      List<ColorPoint> points = new ArrayList<>();
      for (int key = 0; key < HISTOGRAM_SIZE; key++) {
        int count = counts[key];
        if (count == 0) {
          continue;
        }
        points.add(
            new ColorPoint(
                (int) (redSums[key] / count),
                (int) (greenSums[key] / count),
                (int) (blueSums[key] / count),
                count));
      }

      int[] colors = new int[PALETTE_SIZE];
      if (points.isEmpty()) {
        return new Palette(colors, 1);
      }
      List<ColorBox> boxes = new ArrayList<>();
      boxes.add(new ColorBox(points));
      while (boxes.size() < MAX_OPAQUE_COLORS) {
        int splitIndex = bestSplitIndex(boxes);
        if (splitIndex < 0) {
          break;
        }
        ColorBox[] split = boxes.get(splitIndex).split();
        if (split == null) {
          break;
        }
        boxes.set(splitIndex, split[0]);
        boxes.add(split[1]);
      }

      int colorIndex = 1;
      for (ColorBox box : boxes) {
        colors[colorIndex++] = box.averageColor();
      }
      int filler = colors[Math.max(1, colorIndex - 1)];
      Arrays.fill(colors, colorIndex, colors.length, filler);
      return new Palette(colors, colorIndex);
    }

    public int[] colors() {
      return colors;
    }

    public byte[] map(int[] pixels, int width, int height) {
      byte[] mapped = new byte[pixels.length];
      int[] nearestCache = new int[HISTOGRAM_SIZE];
      Arrays.fill(nearestCache, -1);
      int[] currentRed = new int[width + 2];
      int[] currentGreen = new int[width + 2];
      int[] currentBlue = new int[width + 2];
      int[] nextRed = new int[width + 2];
      int[] nextGreen = new int[width + 2];
      int[] nextBlue = new int[width + 2];

      for (int y = 0; y < height; y++) {
        Arrays.fill(nextRed, 0);
        Arrays.fill(nextGreen, 0);
        Arrays.fill(nextBlue, 0);
        for (int x = 0; x < width; x++) {
          int offset = y * width + x;
          int pixel = pixels[offset];
          if (((pixel >>> 24) & 0xff) < ALPHA_THRESHOLD) {
            mapped[offset] = 0;
            continue;
          }

          int red = clamp(((pixel >>> 16) & 0xff) + divideError(currentRed[x + 1]));
          int green = clamp(((pixel >>> 8) & 0xff) + divideError(currentGreen[x + 1]));
          int blue = clamp((pixel & 0xff) + divideError(currentBlue[x + 1]));
          int paletteIndex = nearest(red, green, blue, nearestCache);
          mapped[offset] = (byte) paletteIndex;
          int paletteColor = colors[paletteIndex];
          int redError = red - ((paletteColor >>> 16) & 0xff);
          int greenError = green - ((paletteColor >>> 8) & 0xff);
          int blueError = blue - (paletteColor & 0xff);
          distribute(currentRed, nextRed, x, redError);
          distribute(currentGreen, nextGreen, x, greenError);
          distribute(currentBlue, nextBlue, x, blueError);
        }

        int[] swap = currentRed;
        currentRed = nextRed;
        nextRed = swap;
        swap = currentGreen;
        currentGreen = nextGreen;
        nextGreen = swap;
        swap = currentBlue;
        currentBlue = nextBlue;
        nextBlue = swap;
      }
      return mapped;
    }

    private static int bestSplitIndex(List<ColorBox> boxes) {
      int bestIndex = -1;
      long bestScore = -1;
      for (int index = 0; index < boxes.size(); index++) {
        ColorBox box = boxes.get(index);
        if (box.canSplit() && box.score() > bestScore) {
          bestScore = box.score();
          bestIndex = index;
        }
      }
      return bestIndex;
    }

    private static void distribute(int[] current, int[] next, int x, int error) {
      current[x + 2] += error * 7;
      next[x] += error * 3;
      next[x + 1] += error * 5;
      next[x + 2] += error;
    }

    private static int histogramKey(int red, int green, int blue) {
      return (red >>> 3) << 10 | (green >>> 3) << 5 | (blue >>> 3);
    }

    private int nearest(int red, int green, int blue, int[] cache) {
      int key = histogramKey(red, green, blue);
      int cached = cache[key];
      if (cached >= 0) {
        return cached;
      }
      int bestIndex = 1;
      int bestDistance = Integer.MAX_VALUE;
      for (int index = 1; index < colorCount; index++) {
        int color = colors[index];
        int redDifference = red - ((color >>> 16) & 0xff);
        int greenDifference = green - ((color >>> 8) & 0xff);
        int blueDifference = blue - (color & 0xff);
        int distance =
            redDifference * redDifference
                + greenDifference * greenDifference
                + blueDifference * blueDifference;
        if (distance < bestDistance) {
          bestDistance = distance;
          bestIndex = index;
        }
      }
      cache[key] = bestIndex;
      return bestIndex;
    }
  }
}
