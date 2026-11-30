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
// package org.allbinary.logic.visual.transform.info.objectConfig

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const Document = @import("org/w3c/dom/Document.zig").Document;
const GenericStoreTransformInfoObjectConfig = @import("org/allbinary/logic/visual/transform/info/objectConfig/GenericStoreTransformInfoObjectConfig.zig").GenericStoreTransformInfoObjectConfig;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const OverrideStoreTransformInfoObjectConfig = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.transform.info.objectConfig.OverrideStoreTransformInfoObjectConfig";
    base: GenericStoreTransformInfoObjectConfig = undefined,
    

    pub fn create2(abeClientInformation: ?*AbeClientInformationInterface, transformInfoInterface: ?*TransformInfoInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(abeClientInformation, transformInfoInterface);
        return this;
    }

    pub fn jinit2(this: *Self, abeClientInformation: ?*AbeClientInformationInterface, transformInfoInterface: ?*TransformInfoInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ abeClientInformation, transformInfoInterface });
        Inheritance.bindOverrides(this);
    }
    

    pub fn create3(abeClientInformation: ?*AbeClientInformationInterface, transformInfoInterface: ?*TransformInfoInterface, document: ?*Document) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(abeClientInformation, transformInfoInterface, document);
        return this;
    }

    pub fn jinit3(this: *Self, abeClientInformation: ?*AbeClientInformationInterface, transformInfoInterface: ?*TransformInfoInterface, document: ?*Document) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ abeClientInformation, transformInfoInterface, document });
        _ = Inheritance.call(this, "setDocument", .{ Inheritance.call(this, "generate", .{ Inheritance.receiver(this, "toXmlDoc").toXmlDoc() }) });
        Inheritance.bindOverrides(this);
    }
    

    pub fn create4(abeClientInformation: ?*AbeClientInformationInterface, transformInfoInterface: ?*TransformInfoInterface, name: ?*String, @"type": ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit4(abeClientInformation, transformInfoInterface, name, @"type");
        return this;
    }

    pub fn jinit4(this: *Self, abeClientInformation: ?*AbeClientInformationInterface, transformInfoInterface: ?*TransformInfoInterface, name: ?*String, @"type": ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create4", .{ abeClientInformation, transformInfoInterface, name, @"type" });
        _ = Inheritance.call(this, "setDocument", .{ Inheritance.call(this, "generate", .{ Inheritance.receiver(this, "toXmlDoc").toXmlDoc() }) });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn generate(self: *Self, objectConfigDocument: ?*Document) ?*Document {
        const newObjectConfigDocument: ?*Document = Inheritance.upcast(?*Document, Inheritance.callSuper(&self.base, "generate", .{ objectConfigDocument }));
        return Inheritance.upcast(?*Document, newObjectConfigDocument);
    }
};

