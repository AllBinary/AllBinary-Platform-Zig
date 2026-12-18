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
// package org.allbinary.math

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const MathUtil = @import("org/allbinary/logic/math/MathUtil.zig").MathUtil;

pub const LayerDistanceUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.math.LayerDistanceUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    mathUtil: ?*MathUtil = null,
    var instance: ?*LayerDistanceUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = LayerDistanceUtil.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.mathUtil = Inheritance.upcast(?*MathUtil, MathUtil.getInstance());
    }

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    pub fn getInstance() ?*LayerDistanceUtil {
        Self.jclinit();
        return Inheritance.upcast(?*LayerDistanceUtil, Inheritance.upcast(?*LayerDistanceUtil, LayerDistanceUtil.instance));
    }
    

    pub fn getDistance(self: *Self, layerInterface: ?*AllBinaryLayer, layerInterface2: ?*AllBinaryLayer) i32 {
        const dx: i32 = Inheritance.arithmetic(.subtract, (Inheritance.plus(Inheritance.call(layerInterface.?, "getXP", .{  }), Inheritance.call(layerInterface.?, "getHalfWidth", .{  }))), (Inheritance.plus(Inheritance.call(layerInterface2.?, "getXP", .{  }), Inheritance.call(layerInterface2.?, "getHalfWidth", .{  }))));
        const dy: i32 = Inheritance.arithmetic(.subtract, (Inheritance.plus(Inheritance.call(layerInterface.?, "getYP", .{  }), Inheritance.call(layerInterface.?, "getHalfHeight", .{  }))), (Inheritance.plus(Inheritance.call(layerInterface2.?, "getYP", .{  }), Inheritance.call(layerInterface2.?, "getHalfHeight", .{  }))));
        return Inheritance.number(i32, Inheritance.call(self.mathUtil.?, "sqrt", .{ (dx * dx) + (dy * dy) }));
    }
    

    pub fn getDistance3D(self: *Self, layerInterface: ?*AllBinaryLayer, layerInterface2: ?*AllBinaryLayer) i32 {
        const dx: i32 = Inheritance.arithmetic(.subtract, (Inheritance.plus(Inheritance.call(layerInterface.?, "getXP", .{  }), Inheritance.call(layerInterface.?, "getHalfWidth", .{  }))), (Inheritance.plus(Inheritance.call(layerInterface2.?, "getXP", .{  }), Inheritance.call(layerInterface2.?, "getHalfWidth", .{  }))));
        const dy: i32 = Inheritance.arithmetic(.subtract, (Inheritance.plus(Inheritance.call(layerInterface.?, "getYP", .{  }), Inheritance.call(layerInterface.?, "getHalfHeight", .{  }))), (Inheritance.plus(Inheritance.call(layerInterface2.?, "getYP", .{  }), Inheritance.call(layerInterface2.?, "getHalfHeight", .{  }))));
        const dz: i32 = Inheritance.arithmetic(.subtract, (Inheritance.plus(Inheritance.call(layerInterface.?, "getZP", .{  }), Inheritance.call(layerInterface.?, "getHalfDepth", .{  }))), (Inheritance.plus(Inheritance.call(layerInterface2.?, "getZP", .{  }), Inheritance.call(layerInterface2.?, "getHalfDepth", .{  }))));
        return Inheritance.number(i32, Inheritance.call(self.mathUtil.?, "sqrt", .{ (dx * dx) + (dy * dy) + (dz * dz) }));
    }
    

    pub fn getDistanceAt(self: *Self, layerInterface: ?*AllBinaryLayer, point: ?*GPoint) i32 {
        const dx: i32 = Inheritance.arithmetic(.subtract, Inheritance.call(layerInterface.?, "getXP", .{  }), Inheritance.call(point.?, "getX", .{  }));
        const dy: i32 = Inheritance.arithmetic(.subtract, Inheritance.call(layerInterface.?, "getYP", .{  }), Inheritance.call(point.?, "getY", .{  }));
        return Inheritance.number(i32, Inheritance.call(self.mathUtil.?, "sqrt", .{ (dx * dx) + (dy * dy) }));
    }
};

