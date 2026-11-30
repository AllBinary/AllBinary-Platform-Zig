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
// package org.allbinary.logic.system.os

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AndroidOperatingSystemFactory = @import("org/allbinary/logic/system/os/android/AndroidOperatingSystemFactory.zig").AndroidOperatingSystemFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const GenericOperatingSystem = @import("org/allbinary/logic/system/os/GenericOperatingSystem.zig").GenericOperatingSystem;
const NoOperatingSystem = @import("org/allbinary/logic/system/os/NoOperatingSystem.zig").NoOperatingSystem;
const OperatingSystems = @import("org/allbinary/logic/system/os/OperatingSystems.zig").OperatingSystems;
const SystemProperties = @import("org/allbinary/logic/system/os/SystemProperties.zig").SystemProperties;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const OperatingSystemFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.os.OperatingSystemFactory";
    logUtil: ?*LogUtil = null,
    genericOperatingSystem: ?*GenericOperatingSystem = null,
    hasDetected: bool = false,
    var instance: ?*OperatingSystemFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = OperatingSystemFactory.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.genericOperatingSystem = Inheritance.upcast(?*GenericOperatingSystem, (jclinit_N65887: { Inheritance.clinit(NoOperatingSystem); break :jclinit_N65887 Inheritance.Declaring(NoOperatingSystem, "NO_OPERATING_SYSTEM").NO_OPERATING_SYSTEM; }));
        this.hasDetected = false;
    }
    

    pub fn getInstance() ?*OperatingSystemFactory {
        Self.jclinit();
        return Inheritance.upcast(?*OperatingSystemFactory, Inheritance.upcast(?*OperatingSystemFactory, OperatingSystemFactory.instance));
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
    

    pub fn getOperatingSystemInstance(self: *Self) ?*GenericOperatingSystem {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        { // try
            const systemProperties: ?*SystemProperties = Inheritance.upcast(?*SystemProperties, SystemProperties.getInstance());
            const osName: ?*String = Inheritance.upcast(?*String, systemProperties.?.getName());
            if (!self.hasDetected) {
                self.hasDetected = true;
                if (Inheritance.arithmetic(.greater_equal, Inheritance.call(osName.?, "indexOf", .{ Inheritance.fieldPointer(OperatingSystems.getInstance().?, "ANDROID").* }), 0)) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Found a Android OS"), self, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").* });
                    self.genericOperatingSystem = Inheritance.upcast(@TypeOf(self.genericOperatingSystem), Inheritance.receiverOf(AndroidOperatingSystemFactory.getInstance().?, "getOperatingSystemInstance").getOperatingSystemInstance());
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Operating System Info: ") }).?, "append", .{ Object.toString(Object.of(self.genericOperatingSystem)) }))), self, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").* });
                } else if (Inheritance.arithmetic(.greater_equal, Inheritance.call(osName.?, "indexOf", .{ Inheritance.fieldPointer(OperatingSystems.getInstance().?, "HARMONY").* }), 0)) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Found a Harmony OS"), self, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").* });
                    self.genericOperatingSystem = Inheritance.upcast(@TypeOf(self.genericOperatingSystem), Inheritance.receiverOf(AndroidOperatingSystemFactory.getInstance().?, "getOperatingSystemInstance").getOperatingSystemInstance());
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Operating System Info: ") }).?, "append", .{ Object.toString(Object.of(self.genericOperatingSystem)) }))), self, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").* });
                } else {
                    std.debug.panic("{any}", .{exception: { _ = .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("OS Not Supported: ") }).?, "append", .{ osName }))) }; break :exception error.Exception; }});
                }
            }
        }
        // catch (Exception e):
//             self.genericOperatingSystem = Inheritance.upcast(@TypeOf(self.genericOperatingSystem), (jclinit_N66830: { Inheritance.clinit(NoOperatingSystem); break :jclinit_N66830 Inheritance.Declaring(NoOperatingSystem, "NO_OPERATING_SYSTEM").NO_OPERATING_SYSTEM; }));
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").*, e });
        return Inheritance.upcast(?*GenericOperatingSystem, self.genericOperatingSystem);
    }
};

