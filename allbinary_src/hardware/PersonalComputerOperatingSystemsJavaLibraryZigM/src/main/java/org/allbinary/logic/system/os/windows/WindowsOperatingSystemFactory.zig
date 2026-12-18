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
// package org.allbinary.logic.system.os.windows

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const GenericOperatingSystem = @import("org/allbinary/logic/system/os/GenericOperatingSystem.zig").GenericOperatingSystem;
const NoOperatingSystem = @import("org/allbinary/logic/system/os/NoOperatingSystem.zig").NoOperatingSystem;
const OperatingSystems = @import("org/allbinary/logic/system/os/OperatingSystems.zig").OperatingSystems;
const SystemProperties = @import("org/allbinary/logic/system/os/SystemProperties.zig").SystemProperties;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const WindowsOS = @import("org/allbinary/logic/system/os/windows/WindowsOS.zig").WindowsOS;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const WindowsOperatingSystemFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    var instance: ?*WindowsOperatingSystemFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = WindowsOperatingSystemFactory.create();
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
    }
    

    pub fn getInstance() ?*WindowsOperatingSystemFactory {
        Self.jclinit();
        return Inheritance.upcast(?*WindowsOperatingSystemFactory, Inheritance.upcast(?*WindowsOperatingSystemFactory, WindowsOperatingSystemFactory.instance));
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
        _ = &self;
        { // try
            const operatingSystems: ?*OperatingSystems = Inheritance.upcast(?*OperatingSystems, OperatingSystems.getInstance());
            const osName: ?*String = Inheritance.upcast(?*String, Inheritance.call(SystemProperties.getInstance().?, "getName", .{  }));
            var operatingSystemInterface: ?*GenericOperatingSystem = null;
            if (Inheritance.call(osName.?, "compareTo", .{ Inheritance.fieldPointer(operatingSystems.?, "WINDOWS_NT").* }) == 0) {
                operatingSystemInterface = Inheritance.upcast(@TypeOf(operatingSystemInterface), WindowsOS.create());
            } else if (Inheritance.call(osName.?, "compareTo", .{ Inheritance.fieldPointer(operatingSystems.?, "WINDOWS_10").* }) == 0) {
                operatingSystemInterface = Inheritance.upcast(@TypeOf(operatingSystemInterface), WindowsOS.create());
            } else if (Inheritance.call(osName.?, "compareTo", .{ Inheritance.fieldPointer(operatingSystems.?, "WINDOWS_11").* }) == 0) {
                operatingSystemInterface = Inheritance.upcast(@TypeOf(operatingSystemInterface), WindowsOS.create());
            } else if (Inheritance.call(osName.?, "compareTo", .{ Inheritance.fieldPointer(operatingSystems.?, "WINDOWS2000").* }) == 0) {
                operatingSystemInterface = Inheritance.upcast(@TypeOf(operatingSystemInterface), WindowsOS.create());
            } else if (Inheritance.call(osName.?, "compareTo", .{ Inheritance.fieldPointer(operatingSystems.?, "WINDOWS_XP").* }) == 0) {
                operatingSystemInterface = Inheritance.upcast(@TypeOf(operatingSystemInterface), WindowsOS.create());
            } else if (Inheritance.call(osName.?, "compareTo", .{ Inheritance.fieldPointer(operatingSystems.?, "WINDOWS_VISTA").* }) == 0) {
                operatingSystemInterface = Inheritance.upcast(@TypeOf(operatingSystemInterface), WindowsOS.create());
            } else {
                if (Inheritance.call(operatingSystems.?, "isUnknownSpecificOSAllowed", .{  })) {
                    operatingSystemInterface = Inheritance.upcast(@TypeOf(operatingSystemInterface), WindowsOS.create());
                } else {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("Specific Windows OS Not Supported: "), osName) }; break :exception error.Exception; }});
                }
            }
            return Inheritance.upcast(?*GenericOperatingSystem, operatingSystemInterface);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66850: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66850 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "FACTORYERROR").* })) {
//                 const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").*, e });
//             }
//             return Inheritance.upcast(?*GenericOperatingSystem, Inheritance.upcast(?*GenericOperatingSystem, (jclinit_N67024: { Inheritance.clinit(NoOperatingSystem); break :jclinit_N67024 Inheritance.Declaring(NoOperatingSystem, "NO_OPERATING_SYSTEM").NO_OPERATING_SYSTEM; })));
    }
};

