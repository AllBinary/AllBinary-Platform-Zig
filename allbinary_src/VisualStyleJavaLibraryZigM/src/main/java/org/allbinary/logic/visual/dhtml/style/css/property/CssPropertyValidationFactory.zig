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
// package org.allbinary.logic.visual.dhtml.style.css.property

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ValidationInterface = @import("org/allbinary/logic/control/validate/ValidationInterface.zig").ValidationInterface;
const FontFamilyValidation = @import("org/allbinary/logic/visual/dhtml/style/css/property/font/FontFamilyValidation.zig").FontFamilyValidation;
const Node = @import("org/w3c/dom/Node.zig").Node;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const CssPropertyValidationFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValidationFactory";
    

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
    

    // throws Exception
    pub fn getInstance(node: ?*Node) ?*ValidationInterface {
        return Inheritance.upcast(?*ValidationInterface, Inheritance.upcast(?*ValidationInterface, Inheritance.cast(?*ValidationInterface, Inheritance.callStatic(FontFamilyValidation, "create1", .{ node }))));
    }
};

