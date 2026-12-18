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
// package org.allbinary.logic.io.file

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const File = @import("java/io/File.zig").File;

pub const FilePathData = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.io.file.FilePathData";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    SEPARATORCHAR: u16 = 0,
    PATH_START: ?*String = null,
    var instance: ?*FilePathData = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = FilePathData.create();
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
        this.SEPARATORCHAR = (jclinit_N65739: { Inheritance.clinit(File); break :jclinit_N65739 File.separatorChar; });
        this.PATH_START = Inheritance.upcast(?*String, (jclinit_N65781: { Inheritance.clinit(File); break :jclinit_N65781 File.separator; }));
    }
    

    pub fn getInstance() ?*FilePathData {
        Self.jclinit();
        return Inheritance.upcast(?*FilePathData, Inheritance.upcast(?*FilePathData, FilePathData.instance));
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
        if ((jclinit_N65827: { Inheritance.clinit(File); break :jclinit_N65827 File.separatorChar; }) == '\\') {
            this.PATH_START = Inheritance.upcast(@TypeOf(this.PATH_START), String.plus((jclinit_N65875: { Inheritance.clinit(File); break :jclinit_N65875 File.separator; }), (jclinit_N65891: { Inheritance.clinit(File); break :jclinit_N65891 File.separator; })));
        }
    }
};

