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
// package org.allbinary.input.motion.button

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const AnimationInterface = @import("org/allbinary/animation/AnimationInterface.zig").AnimationInterface;
const CellPosition = @import("org/allbinary/graphics/CellPosition.zig").CellPosition;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const RectangleFactory = @import("org/allbinary/graphics/RectangleFactory.zig").RectangleFactory;
const Paintable = @import("org/allbinary/graphics/paint/Paintable.zig").Paintable;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const TouchButtonInput = @import("org/allbinary/input/motion/button/TouchButtonInput.zig").TouchButtonInput;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TouchButton = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.motion.button.TouchButton";
    base: Paintable = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    touchButtonInput: ?*TouchButtonInput = null,
    animationInterface: ?*Animation = null,
    rawRectangle: ?*Rectangle = null,
    xBorder: i32 = 0,
    yBorder: i32 = 0,
    rectangle: ?*Rectangle = null,
    cellPosition: ?*CellPosition = null,
    animationX: i32 = 0,
    animationY: i32 = 0,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
        
        
        
        
        this.rectangle = Inheritance.upcast(?*Rectangle, (jclinit_N66226: { Inheritance.clinit(RectangleFactory); break :jclinit_N66226 Inheritance.Declaring(RectangleFactory, "SINGLETON").SINGLETON; }));
        
        this.animationX = 0;
        this.animationY = 0;
    }
    

    pub fn create6(touchButtonInput: ?*TouchButtonInput, animationInterface: ?*AnimationInterface, rawRectangle: ?*Rectangle, cellPosition: ?*CellPosition, xBorder: i32, yBorder: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit6(touchButtonInput, animationInterface, rawRectangle, cellPosition, xBorder, yBorder);
        return this;
    }

    pub fn jinit6(this: *Self, touchButtonInput: ?*TouchButtonInput, animationInterface: ?*AnimationInterface, rawRectangle: ?*Rectangle, cellPosition: ?*CellPosition, xBorder: i32, yBorder: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.touchButtonInput = touchButtonInput;
        this.animationInterface = Inheritance.upcast(@TypeOf(this.animationInterface), Inheritance.cast(?*Animation, animationInterface));
        this.rawRectangle = rawRectangle;
        this.cellPosition = cellPosition;
        this.xBorder = xBorder;
        this.yBorder = yBorder;
        _ = Inheritance.call(this, "updateRectangle", .{  });
        _ = Inheritance.call(this.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Created: ") }).?, "append", .{ Object.toString(Object.of(this)) }))), this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        Inheritance.bindOverrides(this);
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        _ = Inheritance.call(self.animationInterface.?, "paintXY", .{ graphics, self.animationX, self.animationY });
    }
    

    pub fn updateRectangle(self: *Self) void {
        { // try
            const x: i32 = Inheritance.arithmetic(.multiply, Inheritance.call(self.rawRectangle.?, "getWidth", .{  }), Inheritance.call(self.cellPosition.?, "getColumn", .{  }));
            const y: i32 = Inheritance.arithmetic(.multiply, Inheritance.call(self.rawRectangle.?, "getHeight", .{  }), Inheritance.call(self.cellPosition.?, "getRow", .{  }));
            const pointFactory: ?*PointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
            self.rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(pointFactory.?, "createXY", .{ x + self.xBorder, y + self.yBorder }), Inheritance.call(self.rawRectangle.?, "getWidth", .{  }), Inheritance.call(self.rawRectangle.?, "getHeight", .{  }) });
            const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(self.rectangle.?, "getPoint", .{  }));
            self.animationX = Inheritance.call(point.?, "getX", .{  });
            self.animationY = Inheritance.call(point.?, "getY", .{  });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("updateRectangle"), e });
    }
    

    pub fn getCellPositionP(self: *Self) ?*CellPosition {
        return Inheritance.upcast(?*CellPosition, self.cellPosition);
    }
    

    pub fn getRectangleP(self: *Self) ?*Rectangle {
        return Inheritance.upcast(?*Rectangle, self.rectangle);
    }
    

    pub fn getTouchButtonInput(self: *Self) ?*TouchButtonInput {
        return Inheritance.upcast(?*TouchButtonInput, self.touchButtonInput);
    }
    

    pub fn toString(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("TouchButton: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(stringUtil.?, "toString", .{ self.rectangle }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" CellPosition: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(stringUtil.?, "toString", .{ self.cellPosition }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" xBorder: ") });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ self.xBorder });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" yBorder: ") });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ self.yBorder });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
};

