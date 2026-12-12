// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
// package org.allbinary

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Resource = @import("org/eclipse/swt/graphics/Resource.zig").Resource;
const SwtMutableImage = @import("org/microemu/device/swt/SwtMutableImage.zig").SwtMutableImage;
const System = @import("java/lang/System.zig").System;

pub const DisposalUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.DisposalUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    commonStrings: ?*CommonStrings = null,
    var instance: ?*DisposalUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = DisposalUtil.create();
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
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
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
    

    pub fn getInstance() ?*DisposalUtil {
        Self.jclinit();
        return Inheritance.upcast(?*DisposalUtil, Inheritance.upcast(?*DisposalUtil, DisposalUtil.instance));
    }
    

    pub fn disposeImage(self: *Self, image: ?*Image) void {
        if (Object.isNull(image)) {
            return;
        }
        if (Inheritance.call(image.?, "isMutable", .{  })) {
            const mutableImage: ?*SwtMutableImage = Inheritance.upcast(?*SwtMutableImage, Inheritance.cast(?*SwtMutableImage, image));
            _ = Inheritance.call(self, "disposeResource", .{ Inheritance.cast(?*Resource, Inheritance.call(mutableImage.?, "getImage", .{  })) });
        } else {
        }
    }
    

    pub fn disposeResource(self: *Self, resource: ?*Resource) void {
        if (!Inheritance.call(resource.?, "isDisposed", .{  })) {
            _ = std.debug.print("{s}\n", .{String.text(Inheritance.fieldPointer(self.commonStrings.?, "CLOSE").*)});
            _ = Inheritance.call(resource.?, "dispose", .{  });
        }
    }
};

