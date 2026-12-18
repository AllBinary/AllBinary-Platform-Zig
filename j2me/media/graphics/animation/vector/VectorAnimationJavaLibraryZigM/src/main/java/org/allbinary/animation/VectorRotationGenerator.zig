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
// package org.allbinary.animation

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const BasicGraphicsPipeline = @import("org/allbinary/graphics/pipeline/BasicGraphicsPipeline.zig").BasicGraphicsPipeline;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const Angle = @import("org/allbinary/math/Angle.zig").Angle;
const AngleFactory = @import("org/allbinary/math/AngleFactory.zig").AngleFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListS = @import("org/allbinary/util/BasicArrayListS.zig").BasicArrayListS;
const VectorInfo = @import("org/allbinary/vector/VectorInfo.zig").VectorInfo;
const VectorAnimationUtil = @import("org/allbinary/animation/VectorAnimationUtil.zig").VectorAnimationUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const VectorRotationGenerator = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.VectorRotationGenerator";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    vectorAnimationUtil: ?*VectorAnimationUtil = null,
    angleFactory: ?*AngleFactory = null,
    var instance: ?*VectorRotationGenerator = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = VectorRotationGenerator.create();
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
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.vectorAnimationUtil = Inheritance.upcast(?*VectorAnimationUtil, VectorAnimationUtil.getInstance());
        this.angleFactory = Inheritance.upcast(?*AngleFactory, AngleFactory.getInstance());
    }
    

    pub fn getInstance() ?*VectorRotationGenerator {
        Self.jclinit();
        return Inheritance.upcast(?*VectorRotationGenerator, Inheritance.upcast(?*VectorRotationGenerator, VectorRotationGenerator.instance));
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
    

    pub fn getInstance1(self: *Self, vectorRotationInfo: ?*VectorInfo) [][][]i32 {
        return Inheritance.call(self, "getInstanceFrames", .{ Inheritance.call(vectorRotationInfo.?, "getWidth", .{  }), Inheritance.call(vectorRotationInfo.?, "getHeight", .{  }), Inheritance.call(vectorRotationInfo.?, "getPoints", .{  }), Inheritance.call(vectorRotationInfo.?, "getTotalFrames", .{  }) });
    }
    

    pub fn getInstanceFrames(self: *Self, width: i32, height: i32, points: [][]i32, frames: i32) [][][]i32 {
        { // try
            const totalAngle: i16 = Inheritance.fieldPointer(self.angleFactory.?, "TOTAL_ANGLE").*;
            const angleIncrement: i32 = @divTrunc(Inheritance.number(i32, totalAngle), frames);
            const pointsBasicArrayList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.callStatic(BasicArrayListS, "create1", .{ @divTrunc(Inheritance.number(i32, totalAngle), angleIncrement) }));
            const pointBasicArrayList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.callStatic(BasicArrayListS, "create1", .{ @as(i32, @intCast(points.len)) }));
            const pointFactory: ?*PointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
            const size: i32 = @as(i32, @intCast(points.len));
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                _ = Inheritance.call(pointBasicArrayList.?, "add", .{ Inheritance.call(pointFactory.?, "createXY", .{ points[@intCast(index)][@intCast(0)], points[@intCast(index)][@intCast(1)] }) });
                }
            }
            var index: i32 = 0;
            while (index < Inheritance.number(i32, totalAngle)) {
                _ = Inheritance.call(pointsBasicArrayList.?, "add", .{ Inheritance.call(self, "getListAtAngle", .{ width, height, pointBasicArrayList, Inheritance.call(self.angleFactory.?, "getAt", .{ index }) }) });
                index += angleIncrement;
            }
            const newPoints: [][][]i32 = Inheritance.call(self.vectorAnimationUtil.?, "toAnimationArrayFromListOfPointListWithPointsPerFrame", .{ pointsBasicArrayList, Inheritance.call(pointBasicArrayList.?, "size", .{  }) });
            return newPoints;
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").*, e });
//             return Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_INT_ARRAY_ARRAY_ARRAY").*;
    }
    

    // throws Exception
    pub fn getListAtAngle(self: *Self, width: i32, height: i32, pointBasicArrayList: ?*BasicArrayList, angle: ?*Angle) ?*BasicArrayList {
        _ = &self;
        const graphicsPipe: ?*BasicGraphicsPipeline = Inheritance.callStatic(BasicGraphicsPipeline, "create1", .{ pointBasicArrayList });
        _ = Inheritance.call(graphicsPipe.?, "createMatrix", .{  });
        _ = Inheritance.call(graphicsPipe.?, "translate", .{ -(width >> @intCast(1)), -(height >> @intCast(1)) });
        _ = Inheritance.call(graphicsPipe.?, "rotateToAngle", .{ angle });
        _ = Inheritance.call(graphicsPipe.?, "translate", .{ (width >> @intCast(1)), (height >> @intCast(1)) });
        return Inheritance.upcast(?*BasicArrayList, Inheritance.call(graphicsPipe.?, "getMatrix", .{  }));
    }
};

