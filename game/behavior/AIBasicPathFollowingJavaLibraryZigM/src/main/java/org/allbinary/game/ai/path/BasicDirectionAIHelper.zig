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
// package org.allbinary.game.ai.path

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const Direction = @import("org/allbinary/direction/Direction.zig").Direction;
const DirectionFactory = @import("org/allbinary/direction/DirectionFactory.zig").DirectionFactory;
const AngleIncrementInfo = @import("org/allbinary/math/AngleIncrementInfo.zig").AngleIncrementInfo;
const AngleInfo = @import("org/allbinary/math/AngleInfo.zig").AngleInfo;
const Integer = @import("java/lang/Integer.zig").Integer;

pub const BasicDirectionAIHelper = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ai.path.BasicDirectionAIHelper";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    name: ?*String = null,
    angleInfo: ?*AngleInfo = null,

    fn initFields(this: *Self) void {
        _ = this;
        
        
    }
    

    pub fn create2(name: ?*String, angleInfo: ?*AngleInfo) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(name, angleInfo);
        return this;
    }

    pub fn jinit2(this: *Self, name: ?*String, angleInfo: ?*AngleInfo) void {
        _ = &this;
        this.initFields();
        this.name = name;
        this.angleInfo = angleInfo;
    }
    

    pub fn turnAI(self: *Self, frame: i32) i32 {
        var keyDirection: i32 = -1;
        const directionAngle: i32 = Inheritance.call(Inheritance.call(self.angleInfo.?, "getAngleIncrementInfo", .{  }).?, "getFrameAngle", .{ frame });
        const angle: i16 = Inheritance.call(self.angleInfo.?, "getAngle", .{  });
        const degrees: i32 = Inheritance.abs(directionAngle - Inheritance.number(i32, angle));
        if (degrees < 180) {
            if (Inheritance.number(i32, angle) > directionAngle) {
                keyDirection = (jclinit_N66404: { Inheritance.clinit(Canvas); break :jclinit_N66404 Inheritance.Declaring(Canvas, "LEFT").LEFT; });
            } else if (Inheritance.number(i32, angle) < directionAngle) {
                keyDirection = (jclinit_N66363: { Inheritance.clinit(Canvas); break :jclinit_N66363 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; });
            }
        } else {
            if (Inheritance.number(i32, angle) > directionAngle) {
                keyDirection = (jclinit_N66267: { Inheritance.clinit(Canvas); break :jclinit_N66267 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; });
            } else if (Inheritance.number(i32, angle) < directionAngle) {
                keyDirection = (jclinit_N66226: { Inheritance.clinit(Canvas); break :jclinit_N66226 Inheritance.Declaring(Canvas, "LEFT").LEFT; });
            }
        }
        return keyDirection;
    }
    

    pub fn getAIKeyPressed(self: *Self, frame: ?*Integer) i32 {
        const angle: i16 = Inheritance.number(i16, Inheritance.call(Inheritance.call(self.angleInfo.?, "getAngleIncrementInfo", .{  }).?, "getFrameAngle", .{ Inheritance.call(frame.?, "intValue", .{  }) }));
        if (Inheritance.call(self.angleInfo.?, "getAngle", .{  }) != angle) {
            return Inheritance.call(self, "turnAI", .{ Inheritance.call(frame.?, "intValue", .{  }) });
        } else {
            return (jclinit_N66617: { Inheritance.clinit(Canvas); break :jclinit_N66617 Inheritance.Declaring(Canvas, "UP").UP; });
        }
    }
    

    pub fn getAIKeyPressedFromDirection(self: *Self, geographicMapDirectionData: ?*Direction) i32 {
        var keyDirection: i32 = -1;
        const angleIncrementInfo: ?*AngleIncrementInfo = Inheritance.upcast(?*AngleIncrementInfo, Inheritance.call(self.angleInfo.?, "getAngleIncrementInfo", .{  }));
        const directionFactory: ?*DirectionFactory = Inheritance.upcast(?*DirectionFactory, DirectionFactory.getInstance());
        if (Object.same(geographicMapDirectionData, Inheritance.fieldPointer(directionFactory.?, "DOWN").*)) {
            keyDirection = Inheritance.call(self, "getAIKeyPressed", .{ Inheritance.fieldPointer(angleIncrementInfo.?, "DOWN_FRAME").* });
        } else if (Object.same(geographicMapDirectionData, Inheritance.fieldPointer(directionFactory.?, "UP").*)) {
            keyDirection = Inheritance.call(self, "getAIKeyPressed", .{ Inheritance.fieldPointer(angleIncrementInfo.?, "UP_FRAME").* });
        } else if (Object.same(geographicMapDirectionData, Inheritance.fieldPointer(directionFactory.?, "LEFT").*)) {
            keyDirection = Inheritance.call(self, "getAIKeyPressed", .{ Inheritance.fieldPointer(angleIncrementInfo.?, "LEFT_FRAME").* });
        } else if (Object.same(geographicMapDirectionData, Inheritance.fieldPointer(directionFactory.?, "RIGHT").*)) {
            keyDirection = Inheritance.call(self, "getAIKeyPressed", .{ Inheritance.fieldPointer(angleIncrementInfo.?, "RIGHT_FRAME").* });
        }
        return keyDirection;
    }
    

    pub fn getAngleInfoP(self: *Self) ?*AngleInfo {
        return Inheritance.upcast(?*AngleInfo, self.angleInfo);
    }
    

    pub fn getName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.name);
    }
};

