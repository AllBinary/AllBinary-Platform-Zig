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
// package org.allbinary.game.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GamePersistanceStrings = @import("org/allbinary/game/configuration/persistance/GamePersistanceStrings.zig").GamePersistanceStrings;
const PersistentInputMapping = @import("org/allbinary/game/input/mapping/PersistentInputMapping.zig").PersistentInputMapping;
const BasicTouchInputFactory = @import("org/allbinary/input/motion/button/BasicTouchInputFactory.zig").BasicTouchInputFactory;
const TouchMotionGestureFactory = @import("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.zig").TouchMotionGestureFactory;
const TrackballMotionGestureFactory = @import("org/allbinary/input/motion/gesture/TrackballMotionGestureFactory.zig").TrackballMotionGestureFactory;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const Input = @import("org/allbinary/game/input/Input.zig").Input;
const PCKeyFactory = @import("org/allbinary/game/input/PCKeyFactory.zig").PCKeyFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const PCGameInputMapping = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.PCGameInputMapping";
    base: PersistentInputMapping = undefined,
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ Inheritance.fieldPointer(GamePersistanceStrings.getInstance().?, "SAVED_INPUT_CONFIGURATION_RECORD_ID").* });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn init(self: *Self, abeClientInformation: ?*AbeClientInformationInterface) void {
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INIT").* });
        _ = PCKeyFactory.getInstance();
        _ = TouchMotionGestureFactory.getInstance();
        _ = TrackballMotionGestureFactory.getInstance();
        _ = BasicTouchInputFactory.getInstance();
        _ = Inheritance.callSuper(&self.base, "init", .{ abeClientInformation });
        if (Inheritance.receiver(self, "getTotalMapped").getTotalMapped() == 0 or Inheritance.receiver(self, "isDefaultNew").isDefaultNew()) {
            _ = Inheritance.call(Inheritance.receiver(self, "getInputMapping").getInputMapping().?, "addMapping", .{ Inheritance.receiver(self, "getDefault").getDefault() });
            _ = Inheritance.call(self, "save", .{ abeClientInformation });
        }
    }
    

    pub fn isDelete(self: *Self, input: ?*Input) bool {
        _ = &self;
        if (Object.same(input, Inheritance.fieldPointer(PCKeyFactory.getInstance().?, "DEL").*)) {
            return true;
        } else {
            return false;
        }
    }
    

    pub fn isSystemInput(self: *Self, input: ?*Input) bool {
        _ = input;
        _ = &self;
        return false;
    }
};

