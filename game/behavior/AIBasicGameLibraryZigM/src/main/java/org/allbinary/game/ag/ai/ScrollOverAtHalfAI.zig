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
// package org.allbinary.game.ag.ai

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicAI = @import("org/allbinary/game/ai/BasicAI.zig").BasicAI;
const GameInput = @import("org/allbinary/game/input/GameInput.zig").GameInput;
const DisplayInfoSingleton = @import("org/allbinary/graphics/displayable/DisplayInfoSingleton.zig").DisplayInfoSingleton;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ScrollOverAtHalfAI = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.ai.ScrollOverAtHalfAI";
    base: BasicAI = undefined,
    

    pub fn create2(ownerLayerInterface: ?*AllBinaryLayer, gameInput: ?*GameInput) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(ownerLayerInterface, gameInput);
        return this;
    }

    pub fn jinit2(this: *Self, ownerLayerInterface: ?*AllBinaryLayer, gameInput: ?*GameInput) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ ownerLayerInterface, gameInput });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn processAI(self: *Self, allBinaryLayerManager: ?*AllBinaryLayerManager) void {
        _ = allBinaryLayerManager;
        const ownerLayerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(self, "getOwnerLayerInterface", .{  }));
        const x: i32 = Inheritance.call(ownerLayerInterface.?, "getXP", .{  });
        const y: i32 = Inheritance.call(ownerLayerInterface.?, "getYP", .{  });
        const halfWidth: i32 = Inheritance.call(ownerLayerInterface.?, "getHalfWidth", .{  });
        const halfHeight: i32 = Inheritance.call(ownerLayerInterface.?, "getHalfHeight", .{  });
        const displayInfo: ?*DisplayInfoSingleton = Inheritance.upcast(?*DisplayInfoSingleton, DisplayInfoSingleton.getInstance());
        if (Inheritance.arithmetic(.greater, x, Inheritance.arithmetic(.subtract, Inheritance.call(displayInfo.?, "getLastWidth", .{  }), halfWidth))) {
            _ = Inheritance.call(ownerLayerInterface.?, "setPosition", .{ halfWidth + 1, y, Inheritance.call(ownerLayerInterface.?, "getZP", .{  }) });
        }
        if (Inheritance.arithmetic(.greater, y, Inheritance.arithmetic(.subtract, Inheritance.call(displayInfo.?, "getLastHeight", .{  }), halfHeight))) {
            _ = Inheritance.call(ownerLayerInterface.?, "setPosition", .{ x, halfHeight + 1, Inheritance.call(ownerLayerInterface.?, "getZP", .{  }) });
        }
        if (x < -halfWidth) {
            _ = Inheritance.call(ownerLayerInterface.?, "setPosition", .{ Inheritance.arithmetic(.subtract, Inheritance.call(displayInfo.?, "getLastWidth", .{  }), halfWidth), y, Inheritance.call(ownerLayerInterface.?, "getZP", .{  }) });
        }
        if (y < -halfHeight) {
            _ = Inheritance.call(ownerLayerInterface.?, "setPosition", .{ x, Inheritance.arithmetic(.subtract, Inheritance.call(displayInfo.?, "getLastHeight", .{  }), halfHeight), Inheritance.call(ownerLayerInterface.?, "getZP", .{  }) });
        }
    }
};

