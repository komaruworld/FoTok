use std::collections::HashMap;
use std::sync::LazyLock;

#[derive(Clone, Copy, PartialEq, Eq)]
pub(super) enum Form {
    None,
    R4R4,
    R8,
    R8R16,
    R16R16,
    Lit4,
    Lit16,
    Lit32,
    Lit64,
    High16,
    Ref16,
    Ref32,
    TwoRef,
    List,
    Range,
    Three,
    TwoLit16,
    TwoLit8,
    Jump8,
    Jump16,
    Jump32,
    Test,
    TestZero,
    Payload,
}

use Form::*;

impl Form {
    pub fn size(self) -> usize {
        match self {
            None | R4R4 | R8 | Lit4 | Jump8 => 1,
            R16R16 | Ref32 | List | Range | Lit32 | Jump32 | Payload => 3,
            Lit64 => 5,
            _ => 2,
        }
    }
}

pub(super) static OPS: LazyLock<HashMap<&'static str, (u8, Form)>> = LazyLock::new(|| {
    let mut ops = HashMap::new();
    let mut group = |start: u8, form, names: &'static str| {
        for (index, name) in names.split_whitespace().enumerate() {
            ops.insert(name, (start + index as u8, form));
        }
    };
    group(0x00, None, "nop");
    group(0x01, R4R4, "move");
    group(0x02, R8R16, "move/from16");
    group(0x03, R16R16, "move/16");
    group(0x04, R4R4, "move-wide");
    group(0x05, R8R16, "move-wide/from16");
    group(0x06, R16R16, "move-wide/16");
    group(0x07, R4R4, "move-object");
    group(0x08, R8R16, "move-object/from16");
    group(0x09, R16R16, "move-object/16");
    group(
        0x0a,
        R8,
        "move-result move-result-wide move-result-object move-exception",
    );
    group(0x0e, None, "return-void");
    group(0x0f, R8, "return return-wide return-object");
    group(0x12, Lit4, "const/4");
    group(0x13, Lit16, "const/16");
    group(0x14, Lit32, "const");
    group(0x15, High16, "const/high16");
    group(0x16, Lit16, "const-wide/16");
    group(0x17, Lit32, "const-wide/32");
    group(0x18, Lit64, "const-wide");
    group(0x19, High16, "const-wide/high16");
    group(0x1a, Ref16, "const-string");
    group(0x1b, Ref32, "const-string/jumbo");
    group(0x1c, Ref16, "const-class");
    group(0x1d, R8, "monitor-enter monitor-exit");
    group(0x1f, Ref16, "check-cast");
    group(0x20, TwoRef, "instance-of");
    group(0x21, R4R4, "array-length");
    group(0x22, Ref16, "new-instance");
    group(0x23, TwoRef, "new-array");
    group(0x24, List, "filled-new-array");
    group(0x25, Range, "filled-new-array/range");
    group(0x26, Payload, "fill-array-data");
    group(0x27, R8, "throw");
    group(0x28, Jump8, "goto");
    group(0x29, Jump16, "goto/16");
    group(0x2a, Jump32, "goto/32");
    group(0x2b, Payload, "packed-switch sparse-switch");
    group(
        0x2d,
        Three,
        "cmpl-float cmpg-float cmpl-double cmpg-double cmp-long",
    );
    group(0x32, Test, "if-eq if-ne if-lt if-ge if-gt if-le");
    group(0x38, TestZero, "if-eqz if-nez if-ltz if-gez if-gtz if-lez");
    group(
        0x44,
        Three,
        "aget aget-wide aget-object aget-boolean aget-byte aget-char aget-short
                     aput aput-wide aput-object aput-boolean aput-byte aput-char aput-short",
    );
    group(
        0x52,
        TwoRef,
        "iget iget-wide iget-object iget-boolean iget-byte iget-char iget-short
                       iput iput-wide iput-object iput-boolean iput-byte iput-char iput-short",
    );
    group(
        0x60,
        Ref16,
        "sget sget-wide sget-object sget-boolean sget-byte sget-char sget-short
                     sput sput-wide sput-object sput-boolean sput-byte sput-char sput-short",
    );
    group(
        0x6e,
        List,
        "invoke-virtual invoke-super invoke-direct invoke-static invoke-interface",
    );
    group(
        0x74,
        Range,
        "invoke-virtual/range invoke-super/range invoke-direct/range invoke-static/range invoke-interface/range",
    );
    group(0x7b,R4R4,"neg-int not-int neg-long not-long neg-float neg-double int-to-long
        int-to-float int-to-double long-to-int long-to-float long-to-double float-to-int
        float-to-long float-to-double double-to-int double-to-long double-to-float int-to-byte int-to-char int-to-short");
    group(0x90,Three,"add-int sub-int mul-int div-int rem-int and-int or-int xor-int shl-int shr-int ushr-int
        add-long sub-long mul-long div-long rem-long and-long or-long xor-long shl-long shr-long ushr-long
        add-float sub-float mul-float div-float rem-float add-double sub-double mul-double div-double rem-double");
    group(0xb0,R4R4,"add-int/2addr sub-int/2addr mul-int/2addr div-int/2addr rem-int/2addr and-int/2addr or-int/2addr
        xor-int/2addr shl-int/2addr shr-int/2addr ushr-int/2addr add-long/2addr sub-long/2addr mul-long/2addr div-long/2addr
        rem-long/2addr and-long/2addr or-long/2addr xor-long/2addr shl-long/2addr shr-long/2addr ushr-long/2addr
        add-float/2addr sub-float/2addr mul-float/2addr div-float/2addr rem-float/2addr
        add-double/2addr sub-double/2addr mul-double/2addr div-double/2addr rem-double/2addr");
    group(
        0xd0,
        TwoLit16,
        "add-int/lit16 rsub-int mul-int/lit16 div-int/lit16 rem-int/lit16 and-int/lit16 or-int/lit16 xor-int/lit16",
    );
    group(
        0xd8,
        TwoLit8,
        "add-int/lit8 rsub-int/lit8 mul-int/lit8 div-int/lit8 rem-int/lit8 and-int/lit8 or-int/lit8 xor-int/lit8 shl-int/lit8 shr-int/lit8 ushr-int/lit8",
    );
    ops
});
