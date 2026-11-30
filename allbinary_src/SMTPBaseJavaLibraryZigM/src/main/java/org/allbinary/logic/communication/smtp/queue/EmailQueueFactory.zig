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
// package org.allbinary.logic.communication.smtp.queue

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicEmailQueue = @import("org/allbinary/logic/communication/smtp/queue/BasicEmailQueue.zig").BasicEmailQueue;
const EmailQueueInterface = @import("org/allbinary/logic/communication/smtp/queue/EmailQueueInterface.zig").EmailQueueInterface;

pub const EmailQueueFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.smtp.queue.EmailQueueFactory";
    var emailQueueInterface: ?*EmailQueueInterface = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        emailQueueInterface = Inheritance.upcast(?*EmailQueueInterface, Inheritance.cast(?*EmailQueueInterface, BasicEmailQueue.getInstance()));
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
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
    }
    

    pub fn getInstance() ?*EmailQueueInterface {
        Self.jclinit();
        return Inheritance.upcast(?*EmailQueueInterface, Inheritance.upcast(?*EmailQueueInterface, EmailQueueFactory.emailQueueInterface));
    }
};

