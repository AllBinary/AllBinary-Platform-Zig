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
// package org.allbinary.game.ag.layer.hud.basic

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Processor = @import("org/allbinary/canvas/Processor.zig").Processor;
const PlayerGameNotificationHud = @import("org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.zig").PlayerGameNotificationHud;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const NextUnremoveableProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.layer.hud.basic.NextUnremoveableProcessor";
    base: Processor = undefined,
    updateMeasurementProcessor: ?*PlayerGameNotificationHud = null,

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create1(updateMeasurementProcessor: ?*PlayerGameNotificationHud) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(updateMeasurementProcessor);
        return this;
    }

    pub fn jinit1(this: *Self, updateMeasurementProcessor: ?*PlayerGameNotificationHud) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.updateMeasurementProcessor = updateMeasurementProcessor;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn process(self: *Self) void {
        _ = Inheritance.receiver(self.updateMeasurementProcessor.?, "setNextUnremoveableProcess").setNextUnremoveableProcess();
    }
};

