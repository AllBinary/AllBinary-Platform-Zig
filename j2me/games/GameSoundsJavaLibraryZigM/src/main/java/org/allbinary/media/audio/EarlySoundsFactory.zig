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
// package org.allbinary.media.audio

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BaseSoundsFactory = @import("org/allbinary/media/audio/BaseSoundsFactory.zig").BaseSoundsFactory;
const ErrorSound = @import("org/allbinary/media/audio/ErrorSound.zig").ErrorSound;
const SelectSound = @import("org/allbinary/media/audio/SelectSound.zig").SelectSound;
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const EarlySoundsFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.audio.EarlySoundsFactory";
    base: BaseSoundsFactory = undefined,
    var instance: ?*EarlySoundsFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = EarlySoundsFactory.create();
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
        Inheritance.clinit(BaseSoundsFactory);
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
    

    // throws Exception
    pub fn getSoundInterfaceArray(self: *Self) []?*Sound {
        _ = &self;
        const soundInterfaceArray: []?*Sound = array_N65660: { const array_N65660_array = Inheritance.allocateArray(?*Sound, @intCast(2)) catch unreachable; @memset(array_N65660_array, null); break :array_N65660 array_N65660_array; };
        var index: i32 = 0;
        soundInterfaceArray[@intCast(value_N65741: { const value_N65741_value = index; index += 1; break :value_N65741 value_N65741_value; })] = Inheritance.upcast(@TypeOf(soundInterfaceArray[@intCast(value_N65741: { const value_N65741_value = index; index += 1; break :value_N65741 value_N65741_value; })]), SelectSound.getInstance());
        soundInterfaceArray[@intCast(value_N65791: { const value_N65791_value = index; index += 1; break :value_N65791 value_N65791_value; })] = Inheritance.upcast(@TypeOf(soundInterfaceArray[@intCast(value_N65791: { const value_N65791_value = index; index += 1; break :value_N65791 value_N65791_value; })]), ErrorSound.getInstance());
        return soundInterfaceArray;
    }
    

    pub fn getInstance() ?*EarlySoundsFactory {
        Self.jclinit();
        return Inheritance.upcast(?*EarlySoundsFactory, Inheritance.upcast(?*EarlySoundsFactory, EarlySoundsFactory.instance));
    }
};

