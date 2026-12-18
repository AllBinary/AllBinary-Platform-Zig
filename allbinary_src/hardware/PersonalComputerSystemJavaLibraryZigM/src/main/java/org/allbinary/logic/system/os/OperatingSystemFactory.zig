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
const Log = @import("org/allbinary/logic/communication/log/Log.zig").Log;
const LogFactory = @import("org/allbinary/logic/communication/log/LogFactory.zig").LogFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LinuxOperatingSystemFactory = @import("org/allbinary/logic/system/os/linux/LinuxOperatingSystemFactory.zig").LinuxOperatingSystemFactory;
const SolarisOperatingSystemFactory = @import("org/allbinary/logic/system/os/solaris/SolarisOperatingSystemFactory.zig").SolarisOperatingSystemFactory;
const WindowsOperatingSystemFactory = @import("org/allbinary/logic/system/os/windows/WindowsOperatingSystemFactory.zig").WindowsOperatingSystemFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const GenericOperatingSystem = @import("org/allbinary/logic/system/os/GenericOperatingSystem.zig").GenericOperatingSystem;
const NoOperatingSystem = @import("org/allbinary/logic/system/os/NoOperatingSystem.zig").NoOperatingSystem;
const OperatingSystems = @import("org/allbinary/logic/system/os/OperatingSystems.zig").OperatingSystems;
const SystemProperties = @import("org/allbinary/logic/system/os/SystemProperties.zig").SystemProperties;
const System = @import("java/lang/System.zig").System;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const OperatingSystemFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.os.OperatingSystemFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    genericOperatingSystem: ?*GenericOperatingSystem = null,
    hasDetected: bool = false,
    var instance: ?*OperatingSystemFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = OperatingSystemFactory.create();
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
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.genericOperatingSystem = Inheritance.upcast(?*GenericOperatingSystem, (jclinit_N66211: { Inheritance.clinit(NoOperatingSystem); break :jclinit_N66211 Inheritance.Declaring(NoOperatingSystem, "NO_OPERATING_SYSTEM").NO_OPERATING_SYSTEM; }));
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
        { // try
            const operatingSystems: ?*OperatingSystems = Inheritance.upcast(?*OperatingSystems, OperatingSystems.getInstance());
            const systemProperties: ?*SystemProperties = Inheritance.upcast(?*SystemProperties, SystemProperties.getInstance());
            const osName: ?*String = Inheritance.upcast(?*String, Inheritance.call(systemProperties.?, "getName", .{  }));
            const osArch: ?*String = Inheritance.upcast(?*String, Inheritance.call(systemProperties.?, "getArch", .{  })); _ = osArch;
            const osVersion: ?*String = Inheritance.upcast(?*String, Inheritance.call(systemProperties.?, "getVersion", .{  })); _ = osVersion;
            if (!self.hasDetected) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("osName: "), osName), self, Inheritance.fieldPointer(self.commonStrings.?, "GET_INSTANCE").* });
                self.hasDetected = true;
                if (Inheritance.arithmetic(.greater_equal, Inheritance.call(osName.?, "indexOf", .{ Inheritance.fieldPointer(operatingSystems.?, "LINUX").* }), 0)) {
                    if (Inheritance.call((jclinit_N67237: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67237 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "FACTORYERROR").* })) {
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Found a Linux OS"), self, Inheritance.fieldPointer(self.commonStrings.?, "GET_INSTANCE").* });
                    }
                    self.genericOperatingSystem = Inheritance.upcast(@TypeOf(self.genericOperatingSystem), Inheritance.call(LinuxOperatingSystemFactory.getInstance().?, "getOperatingSystemInstance", .{  }));
                } else if (Inheritance.arithmetic(.greater_equal, Inheritance.call(osName.?, "indexOf", .{ Inheritance.fieldPointer(operatingSystems.?, "WINDOWS").* }), 0)) {
                    if (Inheritance.call((jclinit_N67071: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67071 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "FACTORYERROR").* })) {
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Found a Windows OS"), self, Inheritance.fieldPointer(self.commonStrings.?, "GET_INSTANCE").* });
                    }
                    self.genericOperatingSystem = Inheritance.upcast(@TypeOf(self.genericOperatingSystem), Inheritance.call(WindowsOperatingSystemFactory.getInstance().?, "getOperatingSystemInstance", .{  }));
                } else if (Inheritance.arithmetic(.greater_equal, Inheritance.call(osName.?, "indexOf", .{ Inheritance.fieldPointer(operatingSystems.?, "SOLARIS").* }), 0)) {
                    if (Inheritance.call((jclinit_N66905: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66905 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "FACTORYERROR").* })) {
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Found a Solaris OS"), self, Inheritance.fieldPointer(self.commonStrings.?, "GET_INSTANCE").* });
                    }
                    self.genericOperatingSystem = Inheritance.upcast(@TypeOf(self.genericOperatingSystem), Inheritance.call(SolarisOperatingSystemFactory.getInstance().?, "getOperatingSystemInstance", .{  }));
                } else {
                    std.debug.panic("java.lang.Exception: {s}", .{String.text(Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("OS Not Supported: ") }).?, "append", .{ osName }))))});
                }
                const log: ?*Log = Inheritance.upcast(?*Log, Inheritance.callStatic(LogFactory, "getInstanceF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("OperatingSystem Info: ") }).?, "append", .{ Inheritance.call(StringUtil.getInstance().?, "toString", .{ self.genericOperatingSystem }) }))), self, Inheritance.fieldPointer(self.commonStrings.?, "GET_INSTANCE").* }));
                _ = std.debug.print("{s}\n", .{String.text(Object.toString(Object.of(log)))});
                _ = Inheritance.call(self.logUtil.?, "putL", .{ log });
            }
            return Inheritance.upcast(?*GenericOperatingSystem, self.genericOperatingSystem);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67661: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67661 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "FACTORYERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "GET_INSTANCE").*, e });
//             }
//             return Inheritance.upcast(?*GenericOperatingSystem, Inheritance.upcast(?*GenericOperatingSystem, (jclinit_N67791: { Inheritance.clinit(NoOperatingSystem); break :jclinit_N67791 Inheritance.Declaring(NoOperatingSystem, "NO_OPERATING_SYSTEM").NO_OPERATING_SYSTEM; })));
    }
};

