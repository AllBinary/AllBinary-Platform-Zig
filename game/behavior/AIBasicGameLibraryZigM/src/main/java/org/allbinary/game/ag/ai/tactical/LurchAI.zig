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
const GameInput = @import("org/allbinary/game/input/GameInput.zig").GameInput;
const DisplayInfoSingleton = @import("org/allbinary/graphics/displayable/DisplayInfoSingleton.zig").DisplayInfoSingleton;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const LurchAI = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.ai.tactical.LurchAI";
    base: BasicAI = undefined,
    currentRelativeAngle: i32 = 0,
    currentSpeed: i32 = 0,

    fn initFields(this: *Self) void {
        this.currentRelativeAngle = 0;
        this.currentSpeed = 0;
    }
    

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
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn processAI(self: *Self, allBinaryLayerManager: ?*AllBinaryLayerManager) void {
        _ = allBinaryLayerManager;
        if (self.currentSpeed == -1) {
            self.currentSpeed = 5;
        } else {
            self.currentSpeed = -1;
        }
        const ownerLayerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(self, "getOwnerLayerInterface", .{  }));
        var x: i32 = Inheritance.call(ownerLayerInterface.?, "getXP", .{  });
        if (Inheritance.arithmetic(.less_equal, Inheritance.arithmetic(.subtract, Inheritance.call(ownerLayerInterface.?, "getXP", .{  }), self.currentSpeed), 0)) {
            _ = Inheritance.call(self, "reverse", .{  });
            _ = Inheritance.call(self, "drop", .{  });
        }
        if (Inheritance.arithmetic(.greater, Inheritance.call(ownerLayerInterface.?, "getX2", .{  }) + self.currentSpeed, Inheritance.call(DisplayInfoSingleton.getInstance().?, "getLastWidth", .{  }))) {
            _ = Inheritance.call(self, "reverse", .{  });
            _ = Inheritance.call(self, "accelerate", .{  });
            _ = Inheritance.call(self, "drop", .{  });
        }
        if (self.currentRelativeAngle == 0) {
            x += self.currentSpeed;
        } else if (self.currentRelativeAngle == 180) {
            x -= self.currentSpeed;
        }
        _ = Inheritance.call(ownerLayerInterface.?, "setPosition", .{ x, Inheritance.call(ownerLayerInterface.?, "getYP", .{  }), Inheritance.call(ownerLayerInterface.?, "getZP", .{  }) });
        if (self.currentRelativeAngle == 0) {
            _ = Inheritance.callSuper(&self.base, "processKeyAI", .{ (jclinit_N66585: { Inheritance.clinit(Canvas); break :jclinit_N66585 Inheritance.Declaring(Canvas, "KEY_NUM0").KEY_NUM0; }) });
        } else if (self.currentRelativeAngle == 180) {
            _ = Inheritance.callSuper(&self.base, "processKeyAI", .{ (jclinit_N66543: { Inheritance.clinit(Canvas); break :jclinit_N66543 Inheritance.Declaring(Canvas, "KEY_POUND").KEY_POUND; }) });
        }
    }
    

    pub fn reverse(self: *Self) void {
        if (self.currentRelativeAngle == 180) {
            self.currentRelativeAngle = 0;
        } else if (self.currentRelativeAngle == 0) {
            self.currentRelativeAngle = 180;
        }
    }
    

    pub fn accelerate(self: *Self) void {
        if (self.currentSpeed < 20) {
            self.currentSpeed += 1;
        }
    }
    

    pub fn drop(self: *Self) void {
        const ownerLayerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(self, "getOwnerLayerInterface", .{  }));
        var y: i32 = Inheritance.call(ownerLayerInterface.?, "getYP", .{  });
        if (Inheritance.arithmetic(.greater, Inheritance.plus(Inheritance.call(ownerLayerInterface.?, "getY2", .{  }), Inheritance.call(ownerLayerInterface.?, "getHeight", .{  })), Inheritance.call(DisplayInfoSingleton.getInstance().?, "getLastHeight", .{  }))) {
            y = 0;
        } else {
            y += Inheritance.call(ownerLayerInterface.?, "getHeight", .{  }) + 1;
        }
        _ = Inheritance.call(ownerLayerInterface.?, "setPosition", .{ Inheritance.call(ownerLayerInterface.?, "getXP", .{  }), y, Inheritance.call(ownerLayerInterface.?, "getZP", .{  }) });
    }
};

