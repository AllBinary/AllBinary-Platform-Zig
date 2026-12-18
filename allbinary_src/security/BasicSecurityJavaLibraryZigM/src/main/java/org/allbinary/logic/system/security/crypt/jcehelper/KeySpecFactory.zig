//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//  
// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.crypt.jcehelper

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const KeySpec = @import("java/security/spec/KeySpec.zig").KeySpec;
const DESKeySpec = @import("javax/crypto/spec/DESKeySpec.zig").DESKeySpec;
const DESedeKeySpec = @import("javax/crypto/spec/DESedeKeySpec.zig").DESedeKeySpec;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const PreLogUtil = @import("org/allbinary/logic/communication/log/PreLogUtil.zig").PreLogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const KeySpecFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    DES: ?*String = null,
    DESEDE: ?*String = null,
    BLOWFISH: ?*String = null,
    var instance: ?*KeySpecFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = KeySpecFactory.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.DES = String.literal("DES");
        this.DESEDE = String.literal("DESede");
        this.BLOWFISH = String.literal("Blowfish");
    }
    

    pub fn getInstance() ?*KeySpecFactory {
        Self.jclinit();
        return Inheritance.upcast(?*KeySpecFactory, Inheritance.upcast(?*KeySpecFactory, KeySpecFactory.instance));
    }
    

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    pub fn getInstance2(self: *Self, algorithm: ?*String, keyData: []i8) ?*KeySpec {
        { // try
            const tsUtil: ?*TsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
            if (Inheritance.call(tsUtil.?, "compareTo", .{ algorithm, self.DES }) == 0) {
                return Inheritance.upcast(?*KeySpec, Inheritance.callStatic(DESKeySpec, "create1", .{ keyData }));
            } else if (Inheritance.call(tsUtil.?, "compareTo", .{ algorithm, self.DESEDE }) == 0) {
                return Inheritance.upcast(?*KeySpec, Inheritance.callStatic(DESedeKeySpec, "create1", .{ keyData }));
            } else {
                std.debug.panic("{any}", .{error.RuntimeException});
            }
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.callStatic(PreLogUtil, "putOE", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").*, e });
//             std.debug.panic("{any}", .{error.RuntimeException});
    }
};

