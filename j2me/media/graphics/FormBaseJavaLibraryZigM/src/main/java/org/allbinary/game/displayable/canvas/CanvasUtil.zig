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
// package org.allbinary.game.displayable.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;

pub const CanvasUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.displayable.canvas.CanvasUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn getKeyName(key: i32) ?*String {
        const commonPhoneStrings: ?*CommonPhoneStrings = Inheritance.upcast(?*CommonPhoneStrings, CommonPhoneStrings.getInstance());
        if (key == (jclinit_N65729: { Inheritance.clinit(Canvas); break :jclinit_N65729 Inheritance.Declaring(Canvas, "UP").UP; })) {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(commonPhoneStrings.?, "UP").*));
        } else if (key == (jclinit_N65761: { Inheritance.clinit(Canvas); break :jclinit_N65761 Inheritance.Declaring(Canvas, "DOWN").DOWN; })) {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(commonPhoneStrings.?, "DOWN").*));
        } else if (key == (jclinit_N65793: { Inheritance.clinit(Canvas); break :jclinit_N65793 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; })) {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(commonPhoneStrings.?, "RIGHT").*));
        } else if (key == (jclinit_N65825: { Inheritance.clinit(Canvas); break :jclinit_N65825 Inheritance.Declaring(Canvas, "LEFT").LEFT; })) {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(commonPhoneStrings.?, "LEFT").*));
        } else if (key == (jclinit_N65857: { Inheritance.clinit(Canvas); break :jclinit_N65857 Inheritance.Declaring(Canvas, "FIRE").FIRE; })) {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(commonPhoneStrings.?, "FIRE").*));
        }
        return String.literal("UNKNOWN KEY");
    }
};

