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
// package org.allbinary.logic.system.os.android

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const GenericOperatingSystem = @import("org/allbinary/logic/system/os/GenericOperatingSystem.zig").GenericOperatingSystem;
const NoOperatingSystem = @import("org/allbinary/logic/system/os/NoOperatingSystem.zig").NoOperatingSystem;
const OperatingSystems = @import("org/allbinary/logic/system/os/OperatingSystems.zig").OperatingSystems;
const SystemProperties = @import("org/allbinary/logic/system/os/SystemProperties.zig").SystemProperties;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const AndroidOS = @import("org/allbinary/logic/system/os/android/AndroidOS.zig").AndroidOS;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AndroidOperatingSystemFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.os.android.AndroidOperatingSystemFactory";
    logUtil: ?*LogUtil = null,
    tsUtil: ?*TsUtil = null,
    var instance: ?*AndroidOperatingSystemFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = AndroidOperatingSystemFactory.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
    }
    

    pub fn getInstance() ?*AndroidOperatingSystemFactory {
        Self.jclinit();
        return Inheritance.upcast(?*AndroidOperatingSystemFactory, Inheritance.upcast(?*AndroidOperatingSystemFactory, AndroidOperatingSystemFactory.instance));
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
    

    // throws Exception
    pub fn getOperatingSystemInstance(self: *Self) ?*GenericOperatingSystem {
        { // try
            var GenericOperatingSystem_: ?*GenericOperatingSystem = null;
            const systemProperties: ?*SystemProperties = Inheritance.upcast(?*SystemProperties, SystemProperties.getInstance());
            const osName: ?*String = Inheritance.upcast(?*String, systemProperties.?.getName());
            if (Inheritance.call(self.tsUtil.?, "compareTo", .{ osName, Inheritance.fieldPointer(OperatingSystems.getInstance().?, "ANDROID").* }) == 0) {
                GenericOperatingSystem_ = Inheritance.upcast(@TypeOf(GenericOperatingSystem_), AndroidOS.create());
            } else {
                if (Inheritance.receiverOf(OperatingSystems.getInstance().?, "isUnknownSpecificOSAllowed").isUnknownSpecificOSAllowed()) {
                    GenericOperatingSystem_ = Inheritance.upcast(@TypeOf(GenericOperatingSystem_), AndroidOS.create());
                } else {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("Specific Android OS Not Supported: "), osName) }; break :exception error.Exception; }});
                }
            }
            return Inheritance.upcast(?*GenericOperatingSystem, GenericOperatingSystem_);
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to get OperatingSystem returning NoOperatingSystem"), self, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").*, e });
//             return Inheritance.upcast(?*GenericOperatingSystem, Inheritance.upcast(?*GenericOperatingSystem, (jclinit_N66526: { Inheritance.clinit(NoOperatingSystem); break :jclinit_N66526 Inheritance.Declaring(NoOperatingSystem, "NO_OPERATING_SYSTEM").NO_OPERATING_SYSTEM; })));
    }
};

