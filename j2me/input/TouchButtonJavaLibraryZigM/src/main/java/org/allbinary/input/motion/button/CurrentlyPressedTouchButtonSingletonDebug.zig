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
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const CurrentlyPressedTouchButtonSingleton = @import("org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingleton.zig").CurrentlyPressedTouchButtonSingleton;
const TouchButtonInput = @import("org/allbinary/input/motion/button/TouchButtonInput.zig").TouchButtonInput;

pub const CurrentlyPressedTouchButtonSingletonDebug = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingletonDebug";
    pub const java_numeric_methods = .{ .{ "releaseAndFired2", "releaseAndFired2" }, };
    base: CurrentlyPressedTouchButtonSingleton = undefined,
    string: ?*String = null,
    listString: ?*String = null,
    appendText: ?*String = null,
    PRESSED_AND_FIRED: ?*String = null,
    PRESSED_AND_NOT_FIRED: ?*String = null,
    ASSOCIATED_RELEASED_AND_FIRED: ?*String = null,
    RELEASED_AND_FIRED: ?*String = null,
    RELEASED_AND_FIRED_2: ?*String = null,
    RELEASED_AND_NOT_FIRED: ?*String = null,
    var instanceC: ?*CurrentlyPressedTouchButtonSingletonDebug = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instanceC = CurrentlyPressedTouchButtonSingletonDebug.create();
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
        Inheritance.clinit(CurrentlyPressedTouchButtonSingleton);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.string = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.listString = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.appendText = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.PRESSED_AND_FIRED = String.literal("pressed & fired");
        this.PRESSED_AND_NOT_FIRED = String.literal("pressed in button but not fired");
        this.ASSOCIATED_RELEASED_AND_FIRED = String.literal("assoc. rel & fired");
        this.RELEASED_AND_FIRED = String.literal("rel & fired 1");
        this.RELEASED_AND_FIRED_2 = String.literal("rel & fired 2");
        this.RELEASED_AND_NOT_FIRED = String.literal("rel & not fired");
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*CurrentlyPressedTouchButtonSingleton {
        Self.jclinit();
        return Inheritance.upcast(?*CurrentlyPressedTouchButtonSingleton, Inheritance.upcast(?*CurrentlyPressedTouchButtonSingleton, CurrentlyPressedTouchButtonSingletonDebug.instanceC));
    }
    

    pub fn appendTouchButtonInput(self: *Self, append_: ?*String, touchButtonInput: ?*TouchButtonInput) void {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of(touchButtonInput)) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "SPACE").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ append_ });
        self.appendText = Inheritance.upcast(@TypeOf(self.appendText), Object.toString(Object.of(stringBuffer)));
        self.string = Inheritance.upcast(@TypeOf(self.string), Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ self.listString }).?, "append", .{ self.appendText }))));
    }
    

    pub fn append(self: *Self, append_: ?*String) void {
        self.appendText = Inheritance.upcast(@TypeOf(self.appendText), Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ self.appendText }).?, "append", .{ append_ }))));
        self.string = Inheritance.upcast(@TypeOf(self.string), Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ self.listString }).?, "append", .{ self.appendText }))));
    }
    

    pub fn clearLog(self: *Self, x: i32, y: i32) void {
        self.appendText = Inheritance.upcast(@TypeOf(self.appendText), Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Inheritance.callStatic(GPoint, "toStringStatic", .{ x, y, 0 }) }).?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "SPACE").* }))));
        self.string = Inheritance.upcast(@TypeOf(self.string), Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ self.listString }).?, "append", .{ self.appendText }))));
    }
    

    pub fn releaseAndNotFired(self: *Self) void {
        _ = Inheritance.call(self, "append", .{ self.RELEASED_AND_NOT_FIRED });
    }
    

    pub fn releaseAndFired(self: *Self, touchButtonInput: ?*TouchButtonInput) void {
        _ = Inheritance.call(self, "appendTouchButtonInput", .{ self.RELEASED_AND_FIRED, touchButtonInput });
    }
    

    pub fn releaseAndFired2(self: *Self, touchButtonInput: ?*TouchButtonInput) void {
        _ = Inheritance.call(self, "appendTouchButtonInput", .{ self.RELEASED_AND_FIRED_2, touchButtonInput });
    }
    

    pub fn releaseAndFiredAssociated(self: *Self, touchButtonInput: ?*TouchButtonInput) void {
        _ = Inheritance.call(self, "appendTouchButtonInput", .{ self.ASSOCIATED_RELEASED_AND_FIRED, touchButtonInput });
    }
    

    pub fn pressedAndFired(self: *Self, touchButtonInput: ?*TouchButtonInput) void {
        _ = Inheritance.call(self, "appendTouchButtonInput", .{ self.PRESSED_AND_FIRED, touchButtonInput });
    }
    

    pub fn pressedAndNotFired(self: *Self, touchButtonInput: ?*TouchButtonInput) void {
        _ = Inheritance.call(self, "appendTouchButtonInput", .{ self.PRESSED_AND_NOT_FIRED, touchButtonInput });
    }
    

    pub fn removeAt(self: *Self, index: i32) ?*TouchButtonInput {
        const touchButtonInput: ?*TouchButtonInput = Inheritance.upcast(?*TouchButtonInput, Inheritance.callSuper(&self.base, "removeAt", .{ index }));
        self.listString = Inheritance.upcast(@TypeOf(self.listString), Object.toString(Object.of(Inheritance.fieldPointer(self, "list").*)));
        self.string = Inheritance.upcast(@TypeOf(self.string), Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ self.listString }).?, "append", .{ self.appendText }))));
        return Inheritance.upcast(?*TouchButtonInput, touchButtonInput);
    }
    

    pub fn remove(self: *Self, touchButtonInput: ?*TouchButtonInput) bool {
        const isRemoved: bool = Inheritance.callSuper(&self.base, "remove", .{ touchButtonInput });
        self.listString = Inheritance.upcast(@TypeOf(self.listString), Object.toString(Object.of(Inheritance.fieldPointer(self, "list").*)));
        self.string = Inheritance.upcast(@TypeOf(self.string), Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ self.listString }).?, "append", .{ self.appendText }))));
        return isRemoved;
    }
    

    pub fn add(self: *Self, touchButtonInput: ?*TouchButtonInput) void {
        _ = Inheritance.callSuper(&self.base, "add", .{ touchButtonInput });
        self.listString = Inheritance.upcast(@TypeOf(self.listString), Object.toString(Object.of(Inheritance.fieldPointer(self, "list").*)));
        self.string = Inheritance.upcast(@TypeOf(self.string), Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ self.listString }).?, "append", .{ self.appendText }))));
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.string);
    }
};

