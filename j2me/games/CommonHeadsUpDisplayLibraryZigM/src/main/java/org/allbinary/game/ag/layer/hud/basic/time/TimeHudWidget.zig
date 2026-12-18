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
// package org.allbinary.game.ag.layer.hud.basic.time

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Font = @import("javax/microedition/lcdui/Font.zig").Font;
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const BasicHud = @import("org/allbinary/game/graphics/hud/BasicHud.zig").BasicHud;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const MyFontProcessor = @import("org/allbinary/graphics/font/MyFontProcessor.zig").MyFontProcessor;
const PrimitiveLongSingleton = @import("org/allbinary/logic/math/PrimitiveLongSingleton.zig").PrimitiveLongSingleton;
const HudTimer = @import("org/allbinary/game/ag/layer/hud/basic/time/HudTimer.zig").HudTimer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TimeHudWidget = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.layer.hud.basic.time.TimeHudWidget";
    base: BasicHud = undefined,
    TIME_STRING: ?*String = null,
    TIME_CHAR_ARRAY: []u16 = &.{},
    offset: i32 = 0,
    string: []u16 = &.{},
    totalDigits: i32 = 0,
    timer: ?*HudTimer = null,

    fn initFields(this: *Self) void {
        this.TIME_STRING = String.literal("Time ");
        this.TIME_CHAR_ARRAY = (allocator.dupe(u16, &[_]u16{ 'T', 'i', 'm', 'e', ' ' }) catch unreachable);
        this.offset = 0;
        this.string = Inheritance.fieldPointer(PrimitiveLongSingleton.getInstance().?, "ZERO").*;
        this.totalDigits = 1;
        
    }
    

    // throws Exception
    pub fn getInstance(location: i32, direction: i32, basicColor: ?*BasicColor, timer: ?*HudTimer) ?*TimeHudWidget {
        return Inheritance.callStatic(TimeHudWidget, "create5", .{ location, direction, 2, basicColor, timer });
    }
    

    pub fn create5(location: i32, direction: i32, bufferZone: i32, basicColor: ?*BasicColor, timer: ?*HudTimer) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit5(location, direction, bufferZone, basicColor, timer);
        return this;
    }

    pub fn jinit5(this: *Self, location: i32, direction: i32, bufferZone: i32, basicColor: ?*BasicColor, timer: ?*HudTimer) void {
        _ = &this;
        Inheritance.construct(&this.base, "create4", .{ location, direction, bufferZone, basicColor });
        this.initFields();
        this.timer = timer;
        _ = Inheritance.call(this, "set", .{  });
        Inheritance.fieldPointer(this, "updateMaxHeight").* = 14;
        Inheritance.bindOverrides(this);
    }
    

    pub fn updateMeasurement(self: *Self, graphics: ?*Graphics) void {
        const font: ?*Font = Inheritance.upcast(?*Font, Inheritance.call(graphics.?, "getFont", .{  }));
        Inheritance.fieldPointer(self, "updateMaxWidth").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "updateMaxWidth").*), Inheritance.arithmetic(.multiply, Inheritance.call(font.?, "getSize", .{  }), 5));
        self.offset = Inheritance.plus(Inheritance.call(font.?, "stringWidth", .{ self.TIME_STRING }), Inheritance.callStatic(MyFontProcessor, "defaultStringWidth", .{ font, 3 }));
        _ = Inheritance.callSuper(&self.base, "updateMeasurement", .{ graphics });
    }
    

    pub fn update(self: *Self) void {
        _ = Inheritance.call(self.timer.?, "update", .{  });
        _ = Inheritance.call(self, "set", .{  });
    }
    

    pub fn set(self: *Self) void {
        self.string = Inheritance.upcast(@TypeOf(self.string), Inheritance.call(self.timer.?, "getTimeChars", .{  }));
        self.totalDigits = Inheritance.call(self.timer.?, "getCurrentTotalDigits", .{  });
    }
    

    pub fn getTimer(self: *Self) ?*HudTimer {
        return Inheritance.upcast(?*HudTimer, self.timer);
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        _ = Inheritance.callSuper(&self.base, "paintDX", .{ graphics, self.TIME_CHAR_ARRAY, 0, @as(i32, @intCast(self.TIME_CHAR_ARRAY.len)), self.string, 0, self.totalDigits, self.offset });
    }
};

