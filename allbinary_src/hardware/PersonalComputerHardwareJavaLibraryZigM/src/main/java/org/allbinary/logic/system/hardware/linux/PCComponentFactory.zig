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
// package org.allbinary.logic.system.hardware.linux

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const ComponentFactory = @import("org/allbinary/logic/system/hardware/components/ComponentFactory.zig").ComponentFactory;
const HardwareComponentInterface = @import("org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface.zig").HardwareComponentInterface;
const Bridge = @import("org/allbinary/logic/system/hardware/components/linux/Bridge.zig").Bridge;
const Ethernet = @import("org/allbinary/logic/system/hardware/components/linux/Ethernet.zig").Ethernet;
const HardDriveController = @import("org/allbinary/logic/system/hardware/components/linux/HardDriveController.zig").HardDriveController;
const Media = @import("org/allbinary/logic/system/hardware/components/linux/Media.zig").Media;
const PCI = @import("org/allbinary/logic/system/hardware/components/linux/PCI.zig").PCI;
const Unknown = @import("org/allbinary/logic/system/hardware/components/linux/Unknown.zig").Unknown;
const Usb = @import("org/allbinary/logic/system/hardware/components/linux/Usb.zig").Usb;
const Video = @import("org/allbinary/logic/system/hardware/components/linux/Video.zig").Video;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const PCComponentFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.hardware.linux.PCComponentFactory";
    logUtil: ?*LogUtil = null,
    componentFactory: ?*ComponentFactory = null,
    var instance: ?*PCComponentFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = PCComponentFactory.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.componentFactory = Inheritance.upcast(?*ComponentFactory, ComponentFactory.getInstance());
    }
    

    pub fn getInstance() ?*PCComponentFactory {
        Self.jclinit();
        return Inheritance.upcast(?*PCComponentFactory, Inheritance.upcast(?*PCComponentFactory, PCComponentFactory.instance));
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
    

    pub fn getInstance2(self: *Self, component: ?*String, componentData: ?*String) ?*HardwareComponentInterface {
        { // try
            if (!Object.isNull(component)) {
                if (Inheritance.call(component.?, "compareTo", .{ Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "ETHERNET").*)) }) == 0) {
                    return Inheritance.upcast(?*HardwareComponentInterface, Inheritance.upcast(?*HardwareComponentInterface, Inheritance.cast(?*HardwareComponentInterface, Inheritance.callStatic(Ethernet, "create1", .{ componentData }))));
                } else if (Inheritance.call(component.?, "compareTo", .{ Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "BRIDGE").*)) }) == 0) {
                    return Inheritance.upcast(?*HardwareComponentInterface, Inheritance.upcast(?*HardwareComponentInterface, Inheritance.cast(?*HardwareComponentInterface, Inheritance.callStatic(Bridge, "create1", .{ componentData }))));
                } else if (Inheritance.call(component.?, "compareTo", .{ Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "IDE").*)) }) == 0) {
                    return Inheritance.upcast(?*HardwareComponentInterface, Inheritance.upcast(?*HardwareComponentInterface, Inheritance.cast(?*HardwareComponentInterface, Inheritance.callStatic(HardDriveController, "create1", .{ componentData }))));
                } else if (Inheritance.call(component.?, "compareTo", .{ Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "MULTIMEDIA").*)) }) == 0) {
                    return Inheritance.upcast(?*HardwareComponentInterface, Inheritance.upcast(?*HardwareComponentInterface, Inheritance.cast(?*HardwareComponentInterface, Inheritance.callStatic(Media, "create1", .{ componentData }))));
                } else if (Inheritance.call(component.?, "compareTo", .{ Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "SCSI").*)) }) == 0) {
                    return Inheritance.upcast(?*HardwareComponentInterface, Inheritance.upcast(?*HardwareComponentInterface, Inheritance.cast(?*HardwareComponentInterface, Inheritance.callStatic(HardDriveController, "create1", .{ componentData }))));
                } else if (Inheritance.call(component.?, "compareTo", .{ Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "USB").*)) }) == 0) {
                    return Inheritance.upcast(?*HardwareComponentInterface, Inheritance.upcast(?*HardwareComponentInterface, Inheritance.cast(?*HardwareComponentInterface, Inheritance.callStatic(Usb, "create1", .{ componentData }))));
                } else if (Inheritance.call(component.?, "compareTo", .{ Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "VGA").*)) }) == 0) {
                    return Inheritance.upcast(?*HardwareComponentInterface, Inheritance.upcast(?*HardwareComponentInterface, Inheritance.cast(?*HardwareComponentInterface, Inheritance.callStatic(Video, "create1", .{ componentData }))));
                } else if (Inheritance.call(component.?, "compareTo", .{ Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "PCI").*)) }) == 0) {
                    return Inheritance.upcast(?*HardwareComponentInterface, Inheritance.upcast(?*HardwareComponentInterface, Inheritance.cast(?*HardwareComponentInterface, Inheritance.callStatic(PCI, "create1", .{ componentData }))));
                }
            }
            return Inheritance.upcast(?*HardwareComponentInterface, Inheritance.upcast(?*HardwareComponentInterface, Inheritance.cast(?*HardwareComponentInterface, Inheritance.callStatic(Unknown, "create1", .{ componentData }))));
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             if (Inheritance.call((jclinit_N67412: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67412 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "FACTORYERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").*, e });
//             }
//             return Inheritance.upcast(?*HardwareComponentInterface, Inheritance.callStatic(Unknown, "create1", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").* }));
    }
    

    pub fn getComponentType(self: *Self, component: ?*String) ?*String {
        if (Inheritance.arithmetic(.greater_equal, Inheritance.call(component.?, "indexOf", .{ Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "ETHERNET").*)) }), 0)) {
            return Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "ETHERNET").*)));
        } else if (Inheritance.arithmetic(.greater_equal, Inheritance.call(component.?, "indexOf", .{ Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "BRIDGE").*)) }), 0)) {
            return Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "BRIDGE").*)));
        } else if (Inheritance.arithmetic(.greater_equal, Inheritance.call(component.?, "indexOf", .{ Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "IDE").*)) }), 0)) {
            return Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "IDE").*)));
        } else if (Inheritance.arithmetic(.greater_equal, Inheritance.call(component.?, "indexOf", .{ Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "MULTIMEDIA").*)) }), 0)) {
            return Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "MULTIMEDIA").*)));
        } else if (Inheritance.arithmetic(.greater_equal, Inheritance.call(component.?, "indexOf", .{ Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "SCSI").*)) }), 0)) {
            return Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "SCSI").*)));
        } else if (Inheritance.arithmetic(.greater_equal, Inheritance.call(component.?, "indexOf", .{ Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "USB").*)) }), 0)) {
            return Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "USB").*)));
        } else if (Inheritance.arithmetic(.greater_equal, Inheritance.call(component.?, "indexOf", .{ Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "VGA").*)) }), 0)) {
            return Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "VGA").*)));
        } else if (Inheritance.call(component.?, "compareTo", .{ Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "PCI").*)) }) == 0) {
            return Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "PCI").*)));
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.fieldPointer(self.componentFactory.?, "UNKNOWN").*)));
    }
};

