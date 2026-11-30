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
// package org.allbinary.logic.visual.dhtml.style.css.property.font

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CssProperty = @import("org/allbinary/logic/visual/dhtml/style/css/property/CssProperty.zig").CssProperty;
const CssPropertyView = @import("org/allbinary/logic/visual/dhtml/style/css/property/CssPropertyView.zig").CssPropertyView;
const Node = @import("org/w3c/dom/Node.zig").Node;
const FontFamilyData = @import("org/allbinary/logic/visual/dhtml/style/css/property/font/FontFamilyData.zig").FontFamilyData;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const FontFamilyView = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyView";
    base: CssPropertyView = undefined,
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ Inheritance.callStatic(CssProperty, "create1", .{ Inheritance.fieldPointer(FontFamilyData.getInstance().?, "VALUE").* }) });
        Inheritance.bindOverrides(this);
    }
    

    pub fn create1(node: ?*Node) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(node);
        return this;
    }

    pub fn jinit1(this: *Self, node: ?*Node) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ Inheritance.callStatic(CssProperty, "create1", .{ node }) });
        Inheritance.bindOverrides(this);
    }
};

