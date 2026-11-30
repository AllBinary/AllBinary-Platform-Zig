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
// package org.allbinary.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AnalogLocationInputProcessor = @import("org/allbinary/android/input/motion/AnalogLocationInputProcessor.zig").AnalogLocationInputProcessor;
const GameInputProcessor = @import("org/allbinary/game/input/GameInputProcessor.zig").GameInputProcessor;
const GameKeyEventSourceInterface = @import("org/allbinary/game/input/GameKeyEventSourceInterface.zig").GameKeyEventSourceInterface;
const GameKeyFactory = @import("org/allbinary/game/input/GameKeyFactory.zig").GameKeyFactory;
const AnalogLocationInput = @import("org/allbinary/game/input/analog/AnalogLocationInput.zig").AnalogLocationInput;
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const GameKeyEventFactory = @import("org/allbinary/game/input/event/GameKeyEventFactory.zig").GameKeyEventFactory;
const CustomGPoint = @import("org/allbinary/graphics/CustomGPoint.zig").CustomGPoint;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const DirectionalAnalogLocationInputProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.DirectionalAnalogLocationInputProcessor";
    pub const java_interfaces = .{ GameKeyEventSourceInterface };
    base: AnalogLocationInputProcessor = undefined,
    logUtil: ?*LogUtil = null,
    inputProcessorArray: []?*GameInputProcessor = &.{},
    gameKeyFactory: ?*GameKeyFactory = null,
    leftGameKeyEvent: ?*GameKeyEvent = null,
    rightGameKeyEvent: ?*GameKeyEvent = null,
    upGameKeyEvent: ?*GameKeyEvent = null,
    downGameKeyEvent: ?*GameKeyEvent = null,
    leftTriggerGameKeyEvent: ?*GameKeyEvent = null,
    rightTriggerGameKeyEvent: ?*GameKeyEvent = null,
    // Implements GameKeyEventSourceInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        this.gameKeyFactory = Inheritance.upcast(?*GameKeyFactory, GameKeyFactory.getInstance());
        this.leftGameKeyEvent = Inheritance.upcast(?*GameKeyEvent, (jclinit_N66094: { Inheritance.clinit(GameKeyEvent); break :jclinit_N66094 Inheritance.Declaring(GameKeyEvent, "NONE").NONE; }));
        this.rightGameKeyEvent = Inheritance.upcast(?*GameKeyEvent, (jclinit_N66140: { Inheritance.clinit(GameKeyEvent); break :jclinit_N66140 Inheritance.Declaring(GameKeyEvent, "NONE").NONE; }));
        this.upGameKeyEvent = Inheritance.upcast(?*GameKeyEvent, (jclinit_N66186: { Inheritance.clinit(GameKeyEvent); break :jclinit_N66186 Inheritance.Declaring(GameKeyEvent, "NONE").NONE; }));
        this.downGameKeyEvent = Inheritance.upcast(?*GameKeyEvent, (jclinit_N66232: { Inheritance.clinit(GameKeyEvent); break :jclinit_N66232 Inheritance.Declaring(GameKeyEvent, "NONE").NONE; }));
        this.leftTriggerGameKeyEvent = Inheritance.upcast(?*GameKeyEvent, (jclinit_N66278: { Inheritance.clinit(GameKeyEvent); break :jclinit_N66278 Inheritance.Declaring(GameKeyEvent, "NONE").NONE; }));
        this.rightTriggerGameKeyEvent = Inheritance.upcast(?*GameKeyEvent, (jclinit_N66324: { Inheritance.clinit(GameKeyEvent); break :jclinit_N66324 Inheritance.Declaring(GameKeyEvent, "NONE").NONE; }));
    }
    

    pub fn create1(inputProcessorArray: []?*GameInputProcessor) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(inputProcessorArray);
        return this;
    }

    pub fn jinit1(this: *Self, inputProcessorArray: []?*GameInputProcessor) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.inputProcessorArray = inputProcessorArray;
        { // try
            this.leftGameKeyEvent = Inheritance.upcast(@TypeOf(this.leftGameKeyEvent), Inheritance.call(GameKeyEventFactory.getInstance().?, "getInstanceForInput", .{ this, Inheritance.fieldPointer(this.gameKeyFactory.?, "LEFT").* }));
            this.rightGameKeyEvent = Inheritance.upcast(@TypeOf(this.rightGameKeyEvent), Inheritance.call(GameKeyEventFactory.getInstance().?, "getInstanceForInput", .{ this, Inheritance.fieldPointer(this.gameKeyFactory.?, "RIGHT").* }));
            this.upGameKeyEvent = Inheritance.upcast(@TypeOf(this.upGameKeyEvent), Inheritance.call(GameKeyEventFactory.getInstance().?, "getInstanceForInput", .{ this, Inheritance.fieldPointer(this.gameKeyFactory.?, "UP").* }));
            this.downGameKeyEvent = Inheritance.upcast(@TypeOf(this.downGameKeyEvent), Inheritance.call(GameKeyEventFactory.getInstance().?, "getInstanceForInput", .{ this, Inheritance.fieldPointer(this.gameKeyFactory.?, "DOWN").* }));
            this.leftTriggerGameKeyEvent = Inheritance.upcast(@TypeOf(this.leftTriggerGameKeyEvent), Inheritance.call(GameKeyEventFactory.getInstance().?, "getInstanceForInput", .{ this, Inheritance.fieldPointer(this.gameKeyFactory.?, "KEY_NUM0").* }));
            this.rightTriggerGameKeyEvent = Inheritance.upcast(@TypeOf(this.rightTriggerGameKeyEvent), Inheritance.call(GameKeyEventFactory.getInstance().?, "getInstanceForInput", .{ this, Inheritance.fieldPointer(this.gameKeyFactory.?, "KEY_NUM5").* }));
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(this.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, this, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").*, e });
        Inheritance.bindOverrides(this);
    }
    

    pub fn process(self: *Self, allbinaryLayerManager: ?*AllBinaryLayerManager, analogLocationInput: ?*AnalogLocationInput) void {
        { // try
            var customGPoint: ?*CustomGPoint = null;
            customGPoint = Inheritance.upcast(@TypeOf(customGPoint), Inheritance.call(analogLocationInput.?, "getCustomGPoint", .{  }));
            const x: i32 = Inheritance.call(customGPoint.?, "getX", .{  });
            const y: i32 = Inheritance.call(customGPoint.?, "getY", .{  });
            const leftTrigger: i32 = Inheritance.call(analogLocationInput.?, "getLeftTrigger", .{  });
            const rightTrigger: i32 = Inheritance.call(analogLocationInput.?, "getRightTrigger", .{  });
            if (x < 0) {
                _ = Inheritance.call(self.inputProcessorArray[@intCast(Inheritance.call(self.leftGameKeyEvent.?, "getKey", .{  }))].?, "processAnalog", .{ allbinaryLayerManager, self.leftGameKeyEvent, x });
            } else if (x > 0) {
                _ = Inheritance.call(self.inputProcessorArray[@intCast(Inheritance.call(self.rightGameKeyEvent.?, "getKey", .{  }))].?, "processAnalog", .{ allbinaryLayerManager, self.rightGameKeyEvent, x });
            }
            if (y < 0) {
                _ = Inheritance.call(self.inputProcessorArray[@intCast(Inheritance.call(self.downGameKeyEvent.?, "getKey", .{  }))].?, "processAnalog", .{ allbinaryLayerManager, self.downGameKeyEvent, y });
            } else if (y > 0) {
                _ = Inheritance.call(self.inputProcessorArray[@intCast(Inheritance.call(self.upGameKeyEvent.?, "getKey", .{  }))].?, "processAnalog", .{ allbinaryLayerManager, self.upGameKeyEvent, y });
            }
            if (leftTrigger > 0) {
                _ = Inheritance.call(self.inputProcessorArray[@intCast(Inheritance.call(self.leftTriggerGameKeyEvent.?, "getKey", .{  }))].?, "processAnalog", .{ allbinaryLayerManager, self.leftTriggerGameKeyEvent, leftTrigger });
            }
            if (rightTrigger > 0) {
                _ = Inheritance.call(self.inputProcessorArray[@intCast(Inheritance.call(self.rightTriggerGameKeyEvent.?, "getKey", .{  }))].?, "processAnalog", .{ allbinaryLayerManager, self.rightTriggerGameKeyEvent, rightTrigger });
            }
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Unable to process analog input"), self, Inheritance.fieldPointer(commonStrings.?, "PROCESS").*, e });
    }
    

    pub fn getSourceId(self: *Self) i32 {
        _ = &self;
        return 0;
    }
};

