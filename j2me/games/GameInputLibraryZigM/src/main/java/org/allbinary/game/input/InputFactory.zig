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
// package org.allbinary.game.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Input = @import("org/allbinary/game/input/Input.zig").Input;

pub const InputFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.InputFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    KEY_CODE_LABEL: ?*String = null,
    DEVICE_ID_LABEL: ?*String = null,
    MAX: i32 = 0,
    inputIntegerArray: []?*Input = &.{},
    NO_INPUT: ?*Input = null,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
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
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.KEY_CODE_LABEL = String.literal("KeyCode: ");
        this.DEVICE_ID_LABEL = String.literal("DeviceId: ");
        this.MAX = Inheritance.call(SmallIntegerSingletonFactory.getInstance().?, "getMin", .{  });
        this.inputIntegerArray = array_N66202: { const array_N66202_array = Inheritance.allocateArray(?*Input, @intCast(this.MAX)) catch unreachable; @memset(array_N66202_array, null); break :array_N66202 array_N66202_array; };
        this.NO_INPUT = Inheritance.callStatic(Input, "create2", .{ 0, Inheritance.fieldPointer(this.commonStrings.?, "UNKNOWN").* });
    }
    

    pub fn getInstance() ?*InputFactory {
        Self.jclinit();
        if (Object.same(InputFactory.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            InputFactory.instance = Inheritance.upcast(@TypeOf(InputFactory.instance), InputFactory.create());
        }
        return Inheritance.upcast(?*InputFactory, Inheritance.upcast(?*InputFactory, Inheritance.cast(?*InputFactory, InputFactory.instance)));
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
        const size: i32 = @as(i32, @intCast(this.inputIntegerArray.len));
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            this.inputIntegerArray[@intCast(index)] = Inheritance.upcast(@TypeOf(this.inputIntegerArray[@intCast(index)]), this.NO_INPUT);
            }
        }
    }
    

    pub fn add(self: *Self, id: i32, input: ?*Input) void {
        self.inputIntegerArray[@intCast(id)] = Inheritance.upcast(@TypeOf(self.inputIntegerArray[@intCast(id)]), input);
    }
    

    pub fn getInstanceById(self: *Self, idParameter: i32) ?*Input {
        var id = idParameter;
        if (id < 0) {
            id = -id;
        }
        if (id > @as(i32, @intCast(self.inputIntegerArray.len))) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Warning id: ") }).?, "appendint", .{ id }))), self, Inheritance.fieldPointer(self.commonStrings.?, "GET_INSTANCE").* });
            return Inheritance.upcast(?*Input, self.NO_INPUT);
        }
        return Inheritance.upcast(?*Input, self.inputIntegerArray[@intCast(id)]);
    }
};

