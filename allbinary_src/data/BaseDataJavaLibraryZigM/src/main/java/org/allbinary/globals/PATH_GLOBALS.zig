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
// package org.allbinary.globals

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AbPathData = @import("org/allbinary/logic/io/path/AbPathData.zig").AbPathData;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;

pub const PATH_GLOBALS = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.globals.PATH_GLOBALS";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    DATA_PATH: ?*String = null,
    INIT_PATH: ?*String = null,
    VIEWS_PATH: ?*String = null,
    LOG_PATH: ?*String = null,
    BACKUP_PATH: ?*String = null,
    var instance: ?*PATH_GLOBALS = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = PATH_GLOBALS.create();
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
        _ = this;
        
        
        
        
        
    }
    

    pub fn getInstance() ?*PATH_GLOBALS {
        Self.jclinit();
        return Inheritance.upcast(?*PATH_GLOBALS, Inheritance.upcast(?*PATH_GLOBALS, PATH_GLOBALS.instance));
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
        const stringBuffer: ?*StringMaker = StringMaker.create();
        const abPathData: ?*AbPathData = Inheritance.upcast(?*AbPathData, AbPathData.getInstance());
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("data") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(abPathData.?, "SEPARATOR").* });
        this.DATA_PATH = Inheritance.upcast(@TypeOf(this.DATA_PATH), Object.toString(Object.of(stringBuffer)));
        _ = Inheritance.call(stringBuffer.?, "delete", .{ 0, Inheritance.call(stringBuffer.?, "length", .{  }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ this.DATA_PATH });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(CommonStrings.getInstance().?, "INIT").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(abPathData.?, "SEPARATOR").* });
        this.INIT_PATH = Inheritance.upcast(@TypeOf(this.INIT_PATH), Object.toString(Object.of(stringBuffer)));
        _ = Inheritance.call(stringBuffer.?, "delete", .{ 0, Inheritance.call(stringBuffer.?, "length", .{  }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ this.DATA_PATH });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("log") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(abPathData.?, "SEPARATOR").* });
        this.LOG_PATH = Inheritance.upcast(@TypeOf(this.LOG_PATH), Object.toString(Object.of(stringBuffer)));
        _ = Inheritance.call(stringBuffer.?, "delete", .{ 0, Inheritance.call(stringBuffer.?, "length", .{  }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ this.DATA_PATH });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("backup") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(abPathData.?, "SEPARATOR").* });
        this.BACKUP_PATH = Inheritance.upcast(@TypeOf(this.BACKUP_PATH), Object.toString(Object.of(stringBuffer)));
        _ = Inheritance.call(stringBuffer.?, "delete", .{ 0, Inheritance.call(stringBuffer.?, "length", .{  }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ this.INIT_PATH });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("views") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(abPathData.?, "SEPARATOR").* });
        this.VIEWS_PATH = Inheritance.upcast(@TypeOf(this.VIEWS_PATH), Object.toString(Object.of(stringBuffer)));
    }
};

