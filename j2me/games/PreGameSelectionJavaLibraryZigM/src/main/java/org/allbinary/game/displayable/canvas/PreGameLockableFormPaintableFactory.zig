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
const ItemPaintable = @import("org/allbinary/graphics/form/ItemPaintable.zig").ItemPaintable;
const ItemPaintableFactory = @import("org/allbinary/graphics/form/ItemPaintableFactory.zig").ItemPaintableFactory;
const PaintableForm = @import("org/allbinary/graphics/form/PaintableForm.zig").PaintableForm;
const ScrollCurrentSelectionForm = @import("org/allbinary/graphics/form/ScrollCurrentSelectionForm.zig").ScrollCurrentSelectionForm;
const PreGameLockablePaintable = @import("org/allbinary/game/displayable/canvas/PreGameLockablePaintable.zig").PreGameLockablePaintable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const PreGameLockableFormPaintableFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.displayable.canvas.PreGameLockableFormPaintableFactory";
    base: ItemPaintableFactory = undefined,
    lockedIndex: i32 = 0,

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create1(lockedIndex: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(lockedIndex);
        return this;
    }

    pub fn jinit1(this: *Self, lockedIndex: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.lockedIndex = lockedIndex;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn getInstanceItemPaintable(self: *Self, paintableForm: ?*PaintableForm) ?*ItemPaintable {
        return Inheritance.upcast(?*ItemPaintable, Inheritance.callStatic(PreGameLockablePaintable, "create2", .{ Inheritance.cast(?*ScrollCurrentSelectionForm, paintableForm), self.lockedIndex }));
    }
};

