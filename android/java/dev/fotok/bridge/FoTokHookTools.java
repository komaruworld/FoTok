package dev.fotok.bridge;

import java.lang.reflect.Array;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.Map;

/**
 * Reflection helpers for local hook testing and object inspection.
 *
 * <p>The helpers intentionally keep all output local to the caller. They do not perform network IO,
 * persistence, or background collection.
 */
public final class FoTokHookTools {
  private static final int DEFAULT_DUMP_DEPTH = 2;

  private FoTokHookTools() {}

  public static Class<?> classForName(String name) throws ClassNotFoundException {
    if ("boolean".equals(name)) {
      return Boolean.TYPE;
    }
    if ("byte".equals(name)) {
      return Byte.TYPE;
    }
    if ("char".equals(name)) {
      return Character.TYPE;
    }
    if ("short".equals(name)) {
      return Short.TYPE;
    }
    if ("int".equals(name)) {
      return Integer.TYPE;
    }
    if ("long".equals(name)) {
      return Long.TYPE;
    }
    if ("float".equals(name)) {
      return Float.TYPE;
    }
    if ("double".equals(name)) {
      return Double.TYPE;
    }
    if ("void".equals(name)) {
      return Void.TYPE;
    }
    return Class.forName(name);
  }

  public static Object newInstance(String className) throws Exception {
    return newInstance(className, emptyArgs());
  }

  public static Object newInstance(String className, Object[] args) throws Exception {
    Class<?> targetClass = classForName(className);
    Object[] safeArgs = safeArgs(args);
    Constructor<?> constructor = findConstructor(targetClass, safeArgs);
    constructor.setAccessible(true);
    return constructor.newInstance(coerceArgs(constructor.getParameterTypes(), safeArgs));
  }

  public static Object callStatic(String className, String methodName) throws Exception {
    return callStatic(className, methodName, emptyArgs());
  }

  public static Object callStatic(String className, String methodName, Object[] args)
      throws Exception {
    Class<?> targetClass = classForName(className);
    Object[] safeArgs = safeArgs(args);
    Method method = findMethod(targetClass, methodName, safeArgs);
    method.setAccessible(true);
    return method.invoke(null, coerceArgs(method.getParameterTypes(), safeArgs));
  }

  public static Object call(Object target, String methodName) throws Exception {
    return call(target, methodName, emptyArgs());
  }

  public static Object call(Object target, String methodName, Object[] args) throws Exception {
    if (target == null) {
      throw new NullPointerException("target");
    }
    Object[] safeArgs = safeArgs(args);
    Method method = findMethod(target.getClass(), methodName, safeArgs);
    method.setAccessible(true);
    return method.invoke(target, coerceArgs(method.getParameterTypes(), safeArgs));
  }

  public static Object getStaticField(String className, String fieldName) throws Exception {
    Field field = findField(classForName(className), fieldName);
    field.setAccessible(true);
    return field.get(null);
  }

  public static Object getField(Object target, String fieldName) throws Exception {
    if (target == null) {
      throw new NullPointerException("target");
    }
    Field field = findField(target.getClass(), fieldName);
    field.setAccessible(true);
    return field.get(target);
  }

  public static Object setStaticField(String className, String fieldName, Object value)
      throws Exception {
    Field field = findField(classForName(className), fieldName);
    field.setAccessible(true);
    Object coercedValue = coerceValue(field.getType(), value);
    field.set(null, coercedValue);
    return coercedValue;
  }

  public static Object setField(Object target, String fieldName, Object value) throws Exception {
    if (target == null) {
      throw new NullPointerException("target");
    }
    Field field = findField(target.getClass(), fieldName);
    field.setAccessible(true);
    Object coercedValue = coerceValue(field.getType(), value);
    field.set(target, coercedValue);
    return coercedValue;
  }

  public static String dumpFields(Object target) {
    return dumpFields(target, DEFAULT_DUMP_DEPTH);
  }

  public static String dumpFields(Object target, int maxDepth) {
    StringBuilder builder = new StringBuilder();
    appendValue(builder, target, maxDepth, new IdentityHashMap<Object, Boolean>());
    return builder.toString();
  }

  public static String dumpStaticFields(String className) throws Exception {
    StringBuilder builder = new StringBuilder();
    Class<?> currentClass = classForName(className);
    while (currentClass != null) {
      Field[] fields = currentClass.getDeclaredFields();
      for (Field field : fields) {
        if (!Modifier.isStatic(field.getModifiers())) {
          continue;
        }
        field.setAccessible(true);
        builder.append(currentClass.getName()).append('#').append(field.getName()).append('=');
        appendValue(builder, field.get(null), 1, new IdentityHashMap<Object, Boolean>());
        builder.append('\n');
      }
      currentClass = currentClass.getSuperclass();
    }
    return builder.toString();
  }

  public static String listFields(String className) throws Exception {
    StringBuilder builder = new StringBuilder();
    Class<?> currentClass = classForName(className);
    while (currentClass != null) {
      Field[] fields = currentClass.getDeclaredFields();
      for (Field field : fields) {
        builder
            .append(Modifier.toString(field.getModifiers()))
            .append(' ')
            .append(field.getType().getName())
            .append(' ')
            .append(currentClass.getName())
            .append('#')
            .append(field.getName())
            .append('\n');
      }
      currentClass = currentClass.getSuperclass();
    }
    return builder.toString();
  }

  public static String listMethods(String className) throws Exception {
    StringBuilder builder = new StringBuilder();
    Class<?> currentClass = classForName(className);
    while (currentClass != null) {
      Method[] methods = currentClass.getDeclaredMethods();
      for (Method method : methods) {
        builder
            .append(Modifier.toString(method.getModifiers()))
            .append(' ')
            .append(method.getReturnType().getName())
            .append(' ')
            .append(currentClass.getName())
            .append('#')
            .append(method.getName())
            .append('(');
        appendTypes(builder, method.getParameterTypes());
        builder.append(")\n");
      }
      currentClass = currentClass.getSuperclass();
    }
    return builder.toString();
  }

  public static String describe(Object value) {
    if (value == null) {
      return "null";
    }
    return value.getClass().getName() + '@' + Integer.toHexString(System.identityHashCode(value));
  }

  private static Object[] emptyArgs() {
    return new Object[0];
  }

  private static Object[] safeArgs(Object[] args) {
    return args == null ? emptyArgs() : args;
  }

  private static Constructor<?> findConstructor(Class<?> targetClass, Object[] args)
      throws NoSuchMethodException {
    Constructor<?>[] constructors = targetClass.getDeclaredConstructors();
    for (Constructor<?> constructor : constructors) {
      if (parametersMatch(constructor.getParameterTypes(), args)) {
        return constructor;
      }
    }
    throw new NoSuchMethodException(targetClass.getName() + "#<init>/" + args.length);
  }

  private static Method findMethod(Class<?> targetClass, String methodName, Object[] args)
      throws NoSuchMethodException {
    Class<?> currentClass = targetClass;
    while (currentClass != null) {
      Method[] methods = currentClass.getDeclaredMethods();
      for (Method method : methods) {
        if (method.getName().equals(methodName)
            && parametersMatch(method.getParameterTypes(), args)) {
          return method;
        }
      }
      currentClass = currentClass.getSuperclass();
    }
    throw new NoSuchMethodException(targetClass.getName() + "#" + methodName + "/" + args.length);
  }

  private static Field findField(Class<?> targetClass, String fieldName)
      throws NoSuchFieldException {
    Class<?> currentClass = targetClass;
    while (currentClass != null) {
      try {
        return currentClass.getDeclaredField(fieldName);
      } catch (NoSuchFieldException ignored) {
        currentClass = currentClass.getSuperclass();
      }
    }
    throw new NoSuchFieldException(targetClass.getName() + "#" + fieldName);
  }

  private static boolean parametersMatch(Class<?>[] parameterTypes, Object[] args) {
    if (parameterTypes.length != args.length) {
      return false;
    }
    for (int index = 0; index < parameterTypes.length; index++) {
      if (!canCoerce(parameterTypes[index], args[index])) {
        return false;
      }
    }
    return true;
  }

  private static Object[] coerceArgs(Class<?>[] parameterTypes, Object[] args) throws Exception {
    Object[] coercedArgs = new Object[parameterTypes.length];
    for (int index = 0; index < parameterTypes.length; index++) {
      coercedArgs[index] = coerceValue(parameterTypes[index], args[index]);
    }
    return coercedArgs;
  }

  @SuppressWarnings({"unchecked", "rawtypes"})
  private static Object coerceValue(Class<?> targetType, Object value) throws Exception {
    if (value == null) {
      return null;
    }
    Class<?> boxedType = boxType(targetType);
    if (boxedType.isInstance(value)) {
      return value;
    }
    if (boxedType == String.class || boxedType == CharSequence.class) {
      return String.valueOf(value);
    }
    if (boxedType == Class.class && value instanceof String) {
      return classForName(String.valueOf(value));
    }
    if (targetType.isEnum() && value instanceof String) {
      return Enum.valueOf(
          (Class<? extends Enum>) targetType.asSubclass(Enum.class), (String) value);
    }
    if (Number.class.isAssignableFrom(boxedType)) {
      Number number = asNumber(value);
      if (boxedType == Byte.class) {
        return Byte.valueOf(number.byteValue());
      }
      if (boxedType == Short.class) {
        return Short.valueOf(number.shortValue());
      }
      if (boxedType == Integer.class) {
        return Integer.valueOf(number.intValue());
      }
      if (boxedType == Long.class) {
        return Long.valueOf(number.longValue());
      }
      if (boxedType == Float.class) {
        return Float.valueOf(number.floatValue());
      }
      if (boxedType == Double.class) {
        return Double.valueOf(number.doubleValue());
      }
    }
    if (boxedType == Boolean.class) {
      return Boolean.valueOf(String.valueOf(value));
    }
    if (boxedType == Character.class) {
      String text = String.valueOf(value);
      return Character.valueOf(text.isEmpty() ? '\0' : text.charAt(0));
    }
    return value;
  }

  private static boolean canCoerce(Class<?> targetType, Object value) {
    if (value == null) {
      return !targetType.isPrimitive();
    }
    Class<?> boxedType = boxType(targetType);
    if (boxedType.isInstance(value)) {
      return true;
    }
    if (boxedType == String.class || boxedType == CharSequence.class) {
      return true;
    }
    if (boxedType == Class.class && value instanceof String) {
      return true;
    }
    if (targetType.isEnum() && value instanceof String) {
      return true;
    }
    if (Number.class.isAssignableFrom(boxedType)) {
      return value instanceof Number || value instanceof String;
    }
    if (boxedType == Boolean.class || boxedType == Character.class) {
      return true;
    }
    return false;
  }

  private static Number asNumber(Object value) {
    if (value instanceof Number) {
      return (Number) value;
    }
    return Double.valueOf(String.valueOf(value));
  }

  private static Class<?> boxType(Class<?> type) {
    if (!type.isPrimitive()) {
      return type;
    }
    if (type == Boolean.TYPE) {
      return Boolean.class;
    }
    if (type == Byte.TYPE) {
      return Byte.class;
    }
    if (type == Character.TYPE) {
      return Character.class;
    }
    if (type == Short.TYPE) {
      return Short.class;
    }
    if (type == Integer.TYPE) {
      return Integer.class;
    }
    if (type == Long.TYPE) {
      return Long.class;
    }
    if (type == Float.TYPE) {
      return Float.class;
    }
    if (type == Double.TYPE) {
      return Double.class;
    }
    return Void.class;
  }

  private static void appendValue(
      StringBuilder builder,
      Object value,
      int depth,
      IdentityHashMap<Object, Boolean> seenObjects) {
    if (value == null) {
      builder.append("null");
      return;
    }
    if (isSimpleValue(value)) {
      builder.append(String.valueOf(value));
      return;
    }
    if (depth <= 0) {
      builder.append(describe(value));
      return;
    }
    if (seenObjects.containsKey(value)) {
      builder.append("<cycle ").append(describe(value)).append('>');
      return;
    }
    seenObjects.put(value, Boolean.TRUE);
    if (value.getClass().isArray()) {
      appendArray(builder, value, depth, seenObjects);
    } else if (value instanceof Iterable) {
      appendIterable(builder, (Iterable<?>) value, depth, seenObjects);
    } else if (value instanceof Map) {
      appendMap(builder, (Map<?, ?>) value, depth, seenObjects);
    } else {
      appendObjectFields(builder, value, depth, seenObjects);
    }
    seenObjects.remove(value);
  }

  private static boolean isSimpleValue(Object value) {
    return value instanceof String
        || value instanceof Number
        || value instanceof Boolean
        || value instanceof Character
        || value instanceof Class
        || value.getClass().isEnum();
  }

  private static void appendArray(
      StringBuilder builder,
      Object value,
      int depth,
      IdentityHashMap<Object, Boolean> seenObjects) {
    int length = Array.getLength(value);
    builder
        .append(value.getClass().getComponentType().getName())
        .append('[')
        .append(length)
        .append("]{");
    for (int index = 0; index < length; index++) {
      if (index > 0) {
        builder.append(", ");
      }
      appendValue(builder, Array.get(value, index), depth - 1, seenObjects);
    }
    builder.append('}');
  }

  private static void appendIterable(
      StringBuilder builder,
      Iterable<?> value,
      int depth,
      IdentityHashMap<Object, Boolean> seenObjects) {
    builder.append(describe(value)).append('{');
    Iterator<?> iterator = value.iterator();
    int index = 0;
    while (iterator.hasNext()) {
      if (index > 0) {
        builder.append(", ");
      }
      appendValue(builder, iterator.next(), depth - 1, seenObjects);
      index++;
    }
    builder.append('}');
  }

  private static void appendMap(
      StringBuilder builder,
      Map<?, ?> value,
      int depth,
      IdentityHashMap<Object, Boolean> seenObjects) {
    builder.append(describe(value)).append('{');
    Iterator<? extends Map.Entry<?, ?>> iterator = value.entrySet().iterator();
    int index = 0;
    while (iterator.hasNext()) {
      Map.Entry<?, ?> entry = iterator.next();
      if (index > 0) {
        builder.append(", ");
      }
      appendValue(builder, entry.getKey(), depth - 1, seenObjects);
      builder.append('=');
      appendValue(builder, entry.getValue(), depth - 1, seenObjects);
      index++;
    }
    builder.append('}');
  }

  private static void appendObjectFields(
      StringBuilder builder,
      Object value,
      int depth,
      IdentityHashMap<Object, Boolean> seenObjects) {
    builder.append(describe(value)).append('{');
    Class<?> currentClass = value.getClass();
    boolean needsSeparator = false;
    while (currentClass != null) {
      Field[] fields = currentClass.getDeclaredFields();
      for (Field field : fields) {
        if (Modifier.isStatic(field.getModifiers())) {
          continue;
        }
        if (needsSeparator) {
          builder.append(", ");
        }
        needsSeparator = true;
        field.setAccessible(true);
        builder.append(currentClass.getName()).append('#').append(field.getName()).append('=');
        try {
          appendValue(builder, field.get(value), depth - 1, seenObjects);
        } catch (Throwable error) {
          builder.append("<error ").append(error.getClass().getName()).append('>');
        }
      }
      currentClass = currentClass.getSuperclass();
    }
    builder.append('}');
  }

  private static void appendTypes(StringBuilder builder, Class<?>[] types) {
    for (int index = 0; index < types.length; index++) {
      if (index > 0) {
        builder.append(", ");
      }
      builder.append(types[index].getName());
    }
  }
}
