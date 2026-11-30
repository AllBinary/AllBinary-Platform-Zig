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
const AllBinaryMediaManager = @import("org/allbinary/media/audio/AllBinaryMediaManager.zig").AllBinaryMediaManager;
const PlayerComposite = @import("org/allbinary/media/audio/PlayerComposite.zig").PlayerComposite;
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const CompositeSound = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.audio.CompositeSound";
    base: Sound = undefined,
    

    pub fn create1(resource: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(resource);
        return this;
    }

    pub fn jinit1(this: *Self, resource: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ resource });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn init(self: *Self) void {
        _ = Inheritance.call(self, "setPlayerP", .{ Inheritance.callStatic(PlayerComposite, "create2", .{ Inheritance.callStatic(AllBinaryMediaManager, "createPlayer", .{ Inheritance.receiver(self, "getResource").getResource() }), 570 }) });
    }
};

