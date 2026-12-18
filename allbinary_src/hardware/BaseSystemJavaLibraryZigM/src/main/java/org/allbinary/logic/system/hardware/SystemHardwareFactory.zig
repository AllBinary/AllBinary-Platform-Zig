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
// package org.allbinary.logic.system.hardware

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const GenericOperatingSystem = @import("org/allbinary/logic/system/os/GenericOperatingSystem.zig").GenericOperatingSystem;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const HardwareFactory = @import("org/allbinary/logic/system/hardware/HardwareFactory.zig").HardwareFactory;
const HardwareInterface = @import("org/allbinary/logic/system/hardware/HardwareInterface.zig").HardwareInterface;
const NoHardware = @import("org/allbinary/logic/system/hardware/NoHardware.zig").NoHardware;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const SystemHardwareFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.hardware.SystemHardwareFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    hardwareInterface: ?*HardwareInterface = null,
    var instance: ?*SystemHardwareFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = SystemHardwareFactory.create();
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
        this.hardwareInterface = Inheritance.upcast(?*HardwareInterface, NoHardware.getInstance());
    }
    

    pub fn getInstance() ?*SystemHardwareFactory {
        Self.jclinit();
        return Inheritance.upcast(?*SystemHardwareFactory, Inheritance.upcast(?*SystemHardwareFactory, SystemHardwareFactory.instance));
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
    

    pub fn getInstance1(self: *Self, operatingSystemInterface: ?*GenericOperatingSystem) ?*HardwareInterface {
        { // try
            if (Object.same(self.hardwareInterface, NoHardware.getInstance())) {
                self.hardwareInterface = Inheritance.upcast(@TypeOf(self.hardwareInterface), Inheritance.call(HardwareFactory.getInstance().?, "getInstance", .{ operatingSystemInterface }));
            }
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Found Hardware"), self, Inheritance.fieldPointer(self.commonStrings.?, "CONSTRUCTOR").* });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "CONSTRUCTOR").*, e });
        return Inheritance.upcast(?*HardwareInterface, self.hardwareInterface);
    }
    

    pub fn static_toString() ?*String {
        Self.jclinit();
        const systemHardwareFactory: ?*SystemHardwareFactory = Inheritance.upcast(?*SystemHardwareFactory, SystemHardwareFactory.getInstance());
        const osBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(osBuffer.?, "append", .{ String.literal("Hardware Info: \n") });
        if (!Object.isNull(systemHardwareFactory.?.hardwareInterface)) {
            _ = Inheritance.call(osBuffer.?, "append", .{ Object.toString(Object.of(systemHardwareFactory.?.hardwareInterface)) });
        } else {
            _ = Inheritance.call(osBuffer.?, "append", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "NULL_STRING").* });
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(osBuffer)));
    }
};

