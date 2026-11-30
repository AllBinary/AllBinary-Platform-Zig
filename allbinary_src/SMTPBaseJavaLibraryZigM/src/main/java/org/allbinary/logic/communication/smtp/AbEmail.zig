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
// package org.allbinary.logic.communication.smtp

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
// const MimeMessage = @import("javax/mail/internet/MimeMessage.zig").MimeMessage;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Email = @import("org/allbinary/logic/communication/smtp/Email.zig").Email;
const EmailInterface = @import("org/allbinary/logic/communication/smtp/EmailInterface.zig").EmailInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AbEmail = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.smtp.AbEmail";
    pub const java_interfaces = .{ EmailInterface };
    email: ?*Email = null,
    // Implements EmailInterface

    fn initFields(this: *Self) void {
        this.email = null;
    }
    

    pub fn create7(server: ?*String, from: ?*String, to: ?*String, subject: ?*String, textBody: ?*String, htmlAttachment: ?*String, contentBase: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit7(server, from, to, subject, textBody, htmlAttachment, contentBase);
        return this;
    }

    pub fn jinit7(this: *Self, server: ?*String, from: ?*String, to: ?*String, subject: ?*String, textBody: ?*String, htmlAttachment: ?*String, contentBase: ?*String) void {
        _ = &this;
        this.initFields();
        if (Inheritance.call((jclinit_N65832: { Inheritance.clinit(LogConfigTypes); break :jclinit_N65832 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGINGERROR").* })) {
            this.email = Inheritance.callStatic(Email, "create8", .{ from, to, subject, server, textBody, htmlAttachment, contentBase, true });
        } else {
            this.email = Inheritance.callStatic(Email, "create7", .{ from, to, subject, server, textBody, htmlAttachment, contentBase });
        }
    }
    

    pub fn getMimeMessage(self: *Self) ?*MimeMessage {
        return Inheritance.upcast(?*MimeMessage, self.email.?.getMimeMessage());
    }
    

    pub fn getDebugInfo(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.email.?.getDebugInfo());
    }
    

    // throws Exception
    pub fn log(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.email.?.log());
    }
    

    // throws Exception
    pub fn toHashMap(self: *Self) ?*HashMap {
        return Inheritance.upcast(?*HashMap, self.email.?.toHashMap());
    }
    

    // throws Exception
    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        return Inheritance.upcast(?*Node, Inheritance.call(self.email.?, "toXmlNode", .{ document }));
    }
    

    pub fn getEmail(self: *Self) ?*Email {
        return Inheritance.upcast(?*Email, Inheritance.upcast(?*Email, Inheritance.cast(?*Email, self.email)));
    }
    

    // throws Exception
    pub fn toXmlDoc(self: *Self) ?*Document {
        return Inheritance.upcast(?*Document, self.email.?.toXmlDoc());
    }
};

