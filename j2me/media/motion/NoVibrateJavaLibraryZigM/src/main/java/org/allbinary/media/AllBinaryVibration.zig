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
// package org.allbinary.media

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameConfigurationCentral = @import("org/allbinary/game/configuration/GameConfigurationCentral.zig").GameConfigurationCentral;
const AllBinaryNoVibration = @import("org/allbinary/media/AllBinaryNoVibration.zig").AllBinaryNoVibration;
const AllBinaryVibrationME = @import("org/allbinary/media/AllBinaryVibrationME.zig").AllBinaryVibrationME;

pub const AllBinaryVibration = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.AllBinaryVibration";
    base: AllBinaryVibrationME = undefined,
    var VIBRATION: ?*AllBinaryVibrationME = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        VIBRATION = Inheritance.upcast(?*AllBinaryVibrationME, (jclinit_N65638: { Inheritance.clinit(AllBinaryNoVibration); break :jclinit_N65638 Inheritance.Declaring(AllBinaryNoVibration, "NO_VIBRATION").NO_VIBRATION; }));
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
        Inheritance.clinit(AllBinaryVibrationME);
        staticInit();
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
        Inheritance.construct(&this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*AllBinaryVibrationME {
        Self.jclinit();
        return Inheritance.upcast(?*AllBinaryVibrationME, Inheritance.upcast(?*AllBinaryVibrationME, AllBinaryVibration.VIBRATION));
    }
    

    pub fn init() void {
        Self.jclinit();
        if (Inheritance.receiverOf(Inheritance.receiverOf(GameConfigurationCentral.getInstance().?.VIBRATION.?, "getValue").getValue().?, "intValue").intValue() == 0) {
            AllBinaryVibration.VIBRATION = Inheritance.upcast(@TypeOf(AllBinaryVibration.VIBRATION), (jclinit_N65873: { Inheritance.clinit(AllBinaryNoVibration); break :jclinit_N65873 Inheritance.Declaring(AllBinaryNoVibration, "NO_VIBRATION").NO_VIBRATION; }));
        } else {
            AllBinaryVibration.VIBRATION = Inheritance.upcast(@TypeOf(AllBinaryVibration.VIBRATION), AllBinaryVibration.create());
        }
    }
    

    pub fn vibrate(self: *Self, duration: i32, @"type": i32, volume: i32) void {
        _ = duration;
        _ = @"type";
        _ = volume;
        _ = &self;
    }
};

