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
// package org.allbinary.game.ag.ai.tactical

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const BasicAI = @import("org/allbinary/game/ai/BasicAI.zig").BasicAI;
const InputProbability = @import("org/allbinary/game/ag/ai/InputProbability.zig").InputProbability;
const GameInput = @import("org/allbinary/game/input/GameInput.zig").GameInput;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const Visitor = @import("org/allbinary/logic/util/visitor/Visitor.zig").Visitor;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicRandomAI = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.ai.tactical.BasicRandomAI";
    base: BasicAI = undefined,
    i_random: i32 = 0,
    inputProbability: ?*InputProbability = null,
    visitor: ?*Visitor = null,
    keyArray: []i32 = &.{},
    myRandomFactory: ?*MyRandomFactory = null,

    fn initFields(this: *Self) void {
        this.i_random = 0;
        
        
        this.keyArray = (allocator.dupe(i32, &[_]i32{ (jclinit_N65986: { Inheritance.clinit(Canvas); break :jclinit_N65986 Inheritance.Declaring(Canvas, "UP").UP; }), (jclinit_N66002: { Inheritance.clinit(Canvas); break :jclinit_N66002 Inheritance.Declaring(Canvas, "DOWN").DOWN; }), (jclinit_N66018: { Inheritance.clinit(Canvas); break :jclinit_N66018 Inheritance.Declaring(Canvas, "LEFT").LEFT; }), (jclinit_N66034: { Inheritance.clinit(Canvas); break :jclinit_N66034 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; }), (jclinit_N66050: { Inheritance.clinit(Canvas); break :jclinit_N66050 Inheritance.Declaring(Canvas, "KEY_NUM1").KEY_NUM1; }), (jclinit_N66066: { Inheritance.clinit(Canvas); break :jclinit_N66066 Inheritance.Declaring(Canvas, "KEY_NUM7").KEY_NUM7; }), (jclinit_N66082: { Inheritance.clinit(Canvas); break :jclinit_N66082 Inheritance.Declaring(Canvas, "KEY_NUM9").KEY_NUM9; }) }) catch unreachable);
        this.myRandomFactory = Inheritance.upcast(?*MyRandomFactory, MyRandomFactory.getInstance());
    }
    

    pub fn create4(ownerLayerInterface: ?*AllBinaryLayer, gameInput: ?*GameInput, inputProbability: ?*InputProbability, visitor: ?*Visitor) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit4(ownerLayerInterface, gameInput, inputProbability, visitor);
        return this;
    }

    pub fn jinit4(this: *Self, ownerLayerInterface: ?*AllBinaryLayer, gameInput: ?*GameInput, inputProbability: ?*InputProbability, visitor: ?*Visitor) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ ownerLayerInterface, gameInput });
        this.initFields();
        this.inputProbability = inputProbability;
        this.visitor = visitor;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn processAI(self: *Self, allBinaryLayerManager: ?*AllBinaryLayerManager) void {
        _ = allBinaryLayerManager;
        if (Inheritance.call(Inheritance.call(self.inputProbability.?, "getTimeDelayHelper", .{  }).?, "isTime", .{ Inheritance.fieldPointer(GameTickTimeDelayHelperFactory.getInstance().?, "startTime").* })) {
            self.i_random = Inheritance.call(self.myRandomFactory.?, "getAbsoluteNextInt", .{ Inheritance.call(self.inputProbability.?, "getMax", .{  }) });
            var repeat: bool = false;
            const repeatLikelyhoodIntegerArray: []?*Integer = Inheritance.call(self.inputProbability.?, "getRepeatLikelyhoodIntegerArray", .{  });
            if (Inheritance.call(self, "getLastKey", .{  }) != -1 and Inheritance.arithmetic(.greater_equal, Inheritance.call(repeatLikelyhoodIntegerArray[@intCast(Inheritance.call(self, "getLastKey", .{  }))].?, "intValue", .{  }), self.i_random)) {
                repeat = true;
            }
            if (!repeat) {
                const likelyhoodIntegerArray: [][]?*Integer = Inheritance.call(self.inputProbability.?, "getLikelyhoodIntegerArray", .{  });
                self.i_random = Inheritance.call(self.myRandomFactory.?, "getAbsoluteNextInt", .{ Inheritance.call(self.inputProbability.?, "getMax", .{  }) });
                const size: i32 = @as(i32, @intCast(self.keyArray.len));
                var likelyhoodIntegerKeyArray: []?*Integer = &.{};
                {
                    var index: i32 = 0;
                    while (index < size) : (index += 1) {
                    const key: i32 = self.keyArray[@intCast(index)];
                    likelyhoodIntegerKeyArray = Inheritance.upcast(@TypeOf(likelyhoodIntegerKeyArray), likelyhoodIntegerArray[@intCast(key)]);
                    if (@as(i32, @intCast(likelyhoodIntegerArray.len)) >= key and !Object.isNull(likelyhoodIntegerKeyArray[@intCast(0)])) {
                        if (Inheritance.arithmetic(.greater_equal, self.i_random, Inheritance.call(likelyhoodIntegerKeyArray[@intCast(0)].?, "intValue", .{  })) and Inheritance.arithmetic(.less, self.i_random, Inheritance.call(likelyhoodIntegerKeyArray[@intCast(1)].?, "intValue", .{  }))) {
                            _ = Inheritance.call(self, "setLastKey", .{ key });
                            break;
                        }
                    }
                    }
                }
            }
            _ = Inheritance.call(self.visitor.?, "visit", .{ self });
        }
    }
};

