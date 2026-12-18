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
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const BasicArrayListUtil = @import("org/allbinary/util/BasicArrayListUtil.zig").BasicArrayListUtil;
const BaseTouchInput = @import("org/allbinary/input/motion/button/BaseTouchInput.zig").BaseTouchInput;
const BasicTouchButtonCellPositionFactory = @import("org/allbinary/input/motion/button/BasicTouchButtonCellPositionFactory.zig").BasicTouchButtonCellPositionFactory;
const BasicTouchInputFactory = @import("org/allbinary/input/motion/button/BasicTouchInputFactory.zig").BasicTouchInputFactory;
const CommonButtons = @import("org/allbinary/input/motion/button/CommonButtons.zig").CommonButtons;
const TouchButton = @import("org/allbinary/input/motion/button/TouchButton.zig").TouchButton;
const TouchButtonDownResource = @import("org/allbinary/input/motion/button/TouchButtonDownResource.zig").TouchButtonDownResource;
const TouchButtonLocationHelper = @import("org/allbinary/input/motion/button/TouchButtonLocationHelper.zig").TouchButtonLocationHelper;
const TouchButtonTurnLeftResource = @import("org/allbinary/input/motion/button/TouchButtonTurnLeftResource.zig").TouchButtonTurnLeftResource;
const TouchButtonTurnRightResource = @import("org/allbinary/input/motion/button/TouchButtonTurnRightResource.zig").TouchButtonTurnRightResource;
const TouchButtonUpResource = @import("org/allbinary/input/motion/button/TouchButtonUpResource.zig").TouchButtonUpResource;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicTouchButtonsBuilder = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.motion.button.BasicTouchButtonsBuilder";
    base: BaseTouchInput = undefined,
    logUtil: ?*LogUtil = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
    }

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getList(self: *Self) ?*BasicArrayList {
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").* });
            const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
            const commonButtons: ?*CommonButtons = Inheritance.upcast(?*CommonButtons, CommonButtons.getInstance());
            const touchButtonLocationHelper: ?*TouchButtonLocationHelper = TouchButtonLocationHelper.create();
            const basicTouchButtonCellPositionFactory: ?*BasicTouchButtonCellPositionFactory = BasicTouchButtonCellPositionFactory.create();
            const UP: ?*TouchButton = Inheritance.upcast(?*TouchButton, Inheritance.callStatic(TouchButton, "createButton", .{ Inheritance.fieldPointer(BasicTouchInputFactory.getInstance().?, "UP").*, TouchButtonUpResource.getInstance(), Inheritance.fieldPointer(commonButtons.?, "NORMAL_BUTTON").*, Inheritance.fieldPointer(basicTouchButtonCellPositionFactory.?, "SECOND_FROM_BOTTOM_LEFT").*, Inheritance.call(touchButtonLocationHelper.?, "getColumnsRemainderHalf", .{  }), Inheritance.call(touchButtonLocationHelper.?, "getRowsRemainderHalf", .{  }) }));
            const DOWN: ?*TouchButton = Inheritance.upcast(?*TouchButton, Inheritance.callStatic(TouchButton, "createButton", .{ Inheritance.fieldPointer(BasicTouchInputFactory.getInstance().?, "DOWN").*, TouchButtonDownResource.getInstance(), Inheritance.fieldPointer(commonButtons.?, "NORMAL_BUTTON").*, Inheritance.fieldPointer(basicTouchButtonCellPositionFactory.?, "BOTTOM_LEFT").*, Inheritance.call(touchButtonLocationHelper.?, "getColumnsRemainderHalf", .{  }), Inheritance.call(touchButtonLocationHelper.?, "getRowsRemainderHalf", .{  }) }));
            const LEFT: ?*TouchButton = Inheritance.upcast(?*TouchButton, Inheritance.callStatic(TouchButton, "createButton", .{ Inheritance.fieldPointer(BasicTouchInputFactory.getInstance().?, "SPECIAL_BUTTON_FOUR").*, TouchButtonTurnLeftResource.getInstance(), Inheritance.fieldPointer(commonButtons.?, "NORMAL_BUTTON").*, Inheritance.fieldPointer(basicTouchButtonCellPositionFactory.?, "BOTTOM_SECOND_FROM_RIGHT").*, Inheritance.call(touchButtonLocationHelper.?, "getColumnsRemainderHalf", .{  }), Inheritance.call(touchButtonLocationHelper.?, "getRowsRemainderHalf", .{  }) }));
            const RIGHT: ?*TouchButton = Inheritance.upcast(?*TouchButton, Inheritance.callStatic(TouchButton, "createButton", .{ Inheritance.fieldPointer(BasicTouchInputFactory.getInstance().?, "SPECIAL_BUTTON_THREE").*, TouchButtonTurnRightResource.getInstance(), Inheritance.fieldPointer(commonButtons.?, "NORMAL_BUTTON").*, Inheritance.fieldPointer(basicTouchButtonCellPositionFactory.?, "BOTTOM_RIGHT").*, Inheritance.call(touchButtonLocationHelper.?, "getColumnsRemainderHalf", .{  }), Inheritance.call(touchButtonLocationHelper.?, "getRowsRemainderHalf", .{  }) }));
            _ = Inheritance.call(list.?, "add", .{ UP });
            _ = Inheritance.call(list.?, "add", .{ LEFT });
            _ = Inheritance.call(list.?, "add", .{ RIGHT });
            _ = Inheritance.call(list.?, "add", .{ DOWN });
            return Inheritance.upcast(?*BasicArrayList, list);
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "GET_LIST").*, e });
//             return Inheritance.upcast(?*BasicArrayList, Inheritance.call(BasicArrayListUtil.getInstance().?, "getImmutableInstance", .{  }));
    }
};

