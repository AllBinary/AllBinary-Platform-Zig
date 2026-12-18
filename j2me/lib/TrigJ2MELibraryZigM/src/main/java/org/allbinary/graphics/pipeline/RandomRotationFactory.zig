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
// package org.allbinary.graphics.pipeline

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const AngleFactory = @import("org/allbinary/math/AngleFactory.zig").AngleFactory;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicGraphicsPipeline = @import("org/allbinary/graphics/pipeline/BasicGraphicsPipeline.zig").BasicGraphicsPipeline;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const RandomRotationFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.pipeline.RandomRotationFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    myRandomFactory: ?*MyRandomFactory = null,
    angleFactory: ?*AngleFactory = null,
    var instance: ?*RandomRotationFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = RandomRotationFactory.create();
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
        this.myRandomFactory = Inheritance.upcast(?*MyRandomFactory, MyRandomFactory.getInstance());
        this.angleFactory = Inheritance.upcast(?*AngleFactory, AngleFactory.getInstance());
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
    

    pub fn getInstance() ?*RandomRotationFactory {
        Self.jclinit();
        return Inheritance.upcast(?*RandomRotationFactory, Inheritance.upcast(?*RandomRotationFactory, RandomRotationFactory.instance));
    }
    

    // throws Exception
    pub fn getInstanceList(self: *Self, vector: ?*BasicArrayList, howMuch: i32) ?*BasicArrayList {
        const graphicsPipe: ?*BasicGraphicsPipeline = Inheritance.callStatic(BasicGraphicsPipeline, "create1", .{ vector });
        _ = Inheritance.call(graphicsPipe.?, "createMatrix", .{  });
        _ = Inheritance.call(graphicsPipe.?, "rotateToAngle", .{ Inheritance.call(self.angleFactory.?, "getAt", .{ Inheritance.call(self, "getNextRandomAngle", .{ howMuch }) }) });
        return Inheritance.upcast(?*BasicArrayList, Inheritance.call(graphicsPipe.?, "getMatrix", .{  }));
    }
    

    pub fn getNextRandomAngle(self: *Self, howMuch: i32) i32 {
        return Inheritance.call(self.myRandomFactory.?, "getNextInt", .{ howMuch * 10 });
    }
};

