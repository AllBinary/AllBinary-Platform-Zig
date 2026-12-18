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
// package org.allbinary.logic.system.hardware.components

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Component = @import("org/allbinary/logic/system/hardware/components/Component.zig").Component;
const Class = @import("java/lang/Class.zig").Class;

pub const ComponentFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.hardware.components.ComponentFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    VGA: ?*Component = null,
    IDE: ?*Component = null,
    SCSI: ?*Component = null,
    BRIDGE: ?*Component = null,
    ETHERNET: ?*Component = null,
    USB: ?*Component = null,
    MULTIMEDIA: ?*Component = null,
    PCI: ?*Component = null,
    RAID: ?*Component = null,
    SMBUS: ?*Component = null,
    PIC: ?*Component = null,
    Class: ?*Component = null,
    UNKNOWN: ?*Component = null,
    var instance: ?*ComponentFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ComponentFactory.create();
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
        this.VGA = Inheritance.callStatic(Component, "create1", .{ String.literal("VGA") });
        this.IDE = Inheritance.callStatic(Component, "create1", .{ String.literal("IDE") });
        this.SCSI = Inheritance.callStatic(Component, "create1", .{ String.literal("SCSI") });
        this.BRIDGE = Inheritance.callStatic(Component, "create1", .{ String.literal("bridge") });
        this.ETHERNET = Inheritance.callStatic(Component, "create1", .{ String.literal("Ethernet") });
        this.USB = Inheritance.callStatic(Component, "create1", .{ String.literal("USB") });
        this.MULTIMEDIA = Inheritance.callStatic(Component, "create1", .{ String.literal("Multimedia") });
        this.PCI = Inheritance.callStatic(Component, "create1", .{ String.literal("PCI") });
        this.RAID = Inheritance.callStatic(Component, "create1", .{ String.literal("RAID") });
        this.SMBUS = Inheritance.callStatic(Component, "create1", .{ String.literal("SMBus") });
        this.PIC = Inheritance.callStatic(Component, "create1", .{ String.literal("PIC") });
        this.Class = Inheritance.callStatic(Component, "create1", .{ String.literal("Class") });
        this.UNKNOWN = Inheritance.callStatic(Component, "create1", .{ CommonStrings.getInstance().?.UNKNOWN });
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
    

    pub fn getInstance() ?*ComponentFactory {
        Self.jclinit();
        return Inheritance.upcast(?*ComponentFactory, Inheritance.upcast(?*ComponentFactory, ComponentFactory.instance));
    }
};

