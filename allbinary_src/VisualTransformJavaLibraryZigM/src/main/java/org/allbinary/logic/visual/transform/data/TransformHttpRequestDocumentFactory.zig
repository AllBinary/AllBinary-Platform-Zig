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
// package org.allbinary.logic.visual.transform.data

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const PageContext = @import("javax/servlet/jsp/PageContext.zig").PageContext;
const WeblisketSession = @import("org/allbinary/logic/communication/http/request/session/WeblisketSession.zig").WeblisketSession;
const TransformDocumentInterface = @import("org/allbinary/logic/visual/transform/data/TransformDocumentInterface.zig").TransformDocumentInterface;
const TransformHttpRequestDocument = @import("org/allbinary/logic/visual/transform/data/TransformHttpRequestDocument.zig").TransformHttpRequestDocument;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TransformHttpRequestDocumentFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.transform.data.TransformHttpRequestDocumentFactory";
    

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
    pub fn getInstance(pageContext: ?*PageContext, weblisketSession: ?*WeblisketSession) ?*TransformDocumentInterface {
        return Inheritance.upcast(?*TransformDocumentInterface, Inheritance.upcast(?*TransformDocumentInterface, Inheritance.cast(?*TransformDocumentInterface, Inheritance.callStatic(TransformHttpRequestDocument, "create2", .{ pageContext, weblisketSession }))));
    }
};

