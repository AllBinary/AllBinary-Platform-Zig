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
const BasicVelocityProperties = @import("org/allbinary/game/physics/velocity/BasicVelocityProperties.zig").BasicVelocityProperties;
const VelocityInterfaceCompositeInterface = @import("org/allbinary/game/physics/velocity/VelocityInterfaceCompositeInterface.zig").VelocityInterfaceCompositeInterface;
const DisplayInfoSingleton = @import("org/allbinary/graphics/displayable/DisplayInfoSingleton.zig").DisplayInfoSingleton;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const StopAtEdgeAI = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.ai.StopAtEdgeAI";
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
        const velocityInterfaceCompositeInterface: ?*VelocityInterfaceCompositeInterface = Inheritance.upcast(?*VelocityInterfaceCompositeInterface, (Inheritance.cast(?*VelocityInterfaceCompositeInterface, ownerLayerInterface)));
        const velocityProperties: ?*BasicVelocityProperties = Inheritance.upcast(?*BasicVelocityProperties, Inheritance.call(velocityInterfaceCompositeInterface.?, "getVelocityProperties", .{  }));
        const x: i32 = Inheritance.call(ownerLayerInterface.?, "getXP", .{  });
        const y: i32 = Inheritance.call(ownerLayerInterface.?, "getYP", .{  });
        const x2: i32 = Inheritance.call(ownerLayerInterface.?, "getX2", .{  });
        const y2: i32 = Inheritance.call(ownerLayerInterface.?, "getY2", .{  });
        const width: i32 = Inheritance.call(ownerLayerInterface.?, "getWidth", .{  });
        const height: i32 = Inheritance.call(ownerLayerInterface.?, "getHeight", .{  });
        const displayInfo: ?*DisplayInfoSingleton = Inheritance.upcast(?*DisplayInfoSingleton, DisplayInfoSingleton.getInstance());
        if (Inheritance.arithmetic(.greater, x2 + Inheritance.call(Inheritance.call(velocityProperties.?, "getVelocityXBasicDecimalP", .{  }).?, "getScaled", .{  }), Inheritance.call(displayInfo.?, "getLastWidth", .{  }))) {
            _ = Inheritance.call(ownerLayerInterface.?, "setPosition", .{ Inheritance.arithmetic(.subtract, Inheritance.call(displayInfo.?, "getLastWidth", .{  }), width), y, Inheritance.call(ownerLayerInterface.?, "getZP", .{  }) });
            _ = Inheritance.call(Inheritance.call(velocityProperties.?, "getVelocityYBasicDecimalP", .{  }).?, "setint", .{ 0 });
        }
        if (Inheritance.arithmetic(.greater, y2 + Inheritance.call(Inheritance.call(velocityProperties.?, "getVelocityYBasicDecimalP", .{  }).?, "getScaled", .{  }), Inheritance.call(displayInfo.?, "getLastHeight", .{  }))) {
            _ = Inheritance.call(ownerLayerInterface.?, "setPosition", .{ x, Inheritance.arithmetic(.subtract, Inheritance.call(displayInfo.?, "getLastHeight", .{  }), height), Inheritance.call(ownerLayerInterface.?, "getZP", .{  }) });
            _ = Inheritance.call(Inheritance.call(velocityProperties.?, "getVelocityXBasicDecimalP", .{  }).?, "setint", .{ 0 });
        }
        if (Inheritance.arithmetic(.less, x + Inheritance.call(Inheritance.call(velocityProperties.?, "getVelocityXBasicDecimalP", .{  }).?, "getScaled", .{  }), 0)) {
            _ = Inheritance.call(ownerLayerInterface.?, "setPosition", .{ 0, y, Inheritance.call(ownerLayerInterface.?, "getZP", .{  }) });
            _ = Inheritance.call(Inheritance.call(velocityProperties.?, "getVelocityYBasicDecimalP", .{  }).?, "setint", .{ 0 });
        }
        if (Inheritance.arithmetic(.less, y + Inheritance.call(Inheritance.call(velocityProperties.?, "getVelocityYBasicDecimalP", .{  }).?, "getScaled", .{  }), 0)) {
            _ = Inheritance.call(ownerLayerInterface.?, "setPosition", .{ x, 0, Inheritance.call(ownerLayerInterface.?, "getZP", .{  }) });
            _ = Inheritance.call(Inheritance.call(velocityProperties.?, "getVelocityXBasicDecimalP", .{  }).?, "setint", .{ 0 });
        }
    }
};

