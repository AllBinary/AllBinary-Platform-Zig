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
// package org.allbinary.business.user.commerce.money.payment.types

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AuthorizationType = @import("org/allbinary/business/user/commerce/money/payment/types/AuthorizationType.zig").AuthorizationType;

pub const AuthorizationTypeFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.money.payment.types.AuthorizationTypeFactory";
    NONE: ?*AuthorizationType = null,
    VOICE: ?*AuthorizationType = null,
    RETINAL: ?*AuthorizationType = null,
    IMAGE: ?*AuthorizationType = null,
    DNA: ?*AuthorizationType = null,
    PRINT: ?*AuthorizationType = null,
    CHIP: ?*AuthorizationType = null,
    var instance: ?*AuthorizationTypeFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = AuthorizationTypeFactory.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.NONE = Inheritance.callStatic(AuthorizationType, "create1", .{ String.literal("None") });
        this.VOICE = Inheritance.callStatic(AuthorizationType, "create1", .{ String.literal("Voice") });
        this.RETINAL = Inheritance.callStatic(AuthorizationType, "create1", .{ String.literal("Retinal") });
        this.IMAGE = Inheritance.callStatic(AuthorizationType, "create1", .{ String.literal("Image") });
        this.DNA = Inheritance.callStatic(AuthorizationType, "create1", .{ String.literal("DNA") });
        this.PRINT = Inheritance.callStatic(AuthorizationType, "create1", .{ String.literal("Print") });
        this.CHIP = Inheritance.callStatic(AuthorizationType, "create1", .{ String.literal("Chip") });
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
    

    pub fn getInstance() ?*AuthorizationTypeFactory {
        Self.jclinit();
        return Inheritance.upcast(?*AuthorizationTypeFactory, Inheritance.upcast(?*AuthorizationTypeFactory, AuthorizationTypeFactory.instance));
    }
};

