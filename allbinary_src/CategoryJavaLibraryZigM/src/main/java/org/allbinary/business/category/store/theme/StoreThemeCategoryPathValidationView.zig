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
// package org.allbinary.business.category.store.theme

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ValidationInterface = @import("org/allbinary/logic/control/validate/ValidationInterface.zig").ValidationInterface;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const StoreThemeCategoryInterface = @import("org/allbinary/business/category/store/theme/StoreThemeCategoryInterface.zig").StoreThemeCategoryInterface;
const StoreThemeCategoryPathView = @import("org/allbinary/business/category/store/theme/StoreThemeCategoryPathView.zig").StoreThemeCategoryPathView;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const StoreThemeCategoryPathValidationView = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.category.store.theme.StoreThemeCategoryPathValidationView";
    base: StoreThemeCategoryPathView = undefined,
    // Implements ValidationInterface
    

    pub fn create1(categoryInterface: ?*StoreThemeCategoryInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(categoryInterface);
        return this;
    }

    pub fn jinit1(this: *Self, categoryInterface: ?*StoreThemeCategoryInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ Inheritance.cast(?*StoreThemeCategoryInterface, categoryInterface) });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn isValid(self: *Self) ?*Boolean {
        _ = &self;
        return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N65781: { Inheritance.clinit(Boolean); break :jclinit_N65781 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
    }
    

    // throws Exception
    pub fn toValidationInfoDoc(self: *Self) ?*Document {
        _ = &self;
        return null;
    }
    

    // throws Exception
    pub fn toValidationInfoNode(self: *Self, document: ?*Document) ?*Node {
        _ = document;
        _ = &self;
        return null;
    }
    

    // throws Exception
    pub fn validationInfo(self: *Self) ?*String {
        _ = &self;
        return String.literal("Error");
    }
};

