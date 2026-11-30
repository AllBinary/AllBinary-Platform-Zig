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
const ByteArrayOutputStream = @import("java/io/ByteArrayOutputStream.zig").ByteArrayOutputStream;
const PrintStream = @import("java/io/PrintStream.zig").PrintStream;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const Properties = @import("java/util/Properties.zig").Properties;
// const Address = @import("javax/mail/Address.zig").Address;
// const Authenticator = @import("javax/mail/Authenticator.zig").Authenticator;
// const Message = @import("javax/mail/Message.zig").Message;
// const MessagingException = @import("javax/mail/MessagingException.zig").MessagingException;
// const Session = @import("javax/mail/Session.zig").Session;
// const InternetAddress = @import("javax/mail/internet/InternetAddress.zig").InternetAddress;
// const InternetHeaders = @import("javax/mail/internet/InternetHeaders.zig").InternetHeaders;
// const MimeBodyPart = @import("javax/mail/internet/MimeBodyPart.zig").MimeBodyPart;
// const MimeMessage = @import("javax/mail/internet/MimeMessage.zig").MimeMessage;
// const MimeMultipart = @import("javax/mail/internet/MimeMultipart.zig").MimeMultipart;
const ModDomHelper = @import("org/allbinary/data/tree/dom/ModDomHelper.zig").ModDomHelper;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const EmailData = @import("org/allbinary/logic/communication/smtp/EmailData.zig").EmailData;
const EmailInterface = @import("org/allbinary/logic/communication/smtp/EmailInterface.zig").EmailInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const Email = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.smtp.Email";
    pub const java_interfaces = .{ EmailInterface };
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    msg: ?*MimeMessage = null,
    properties: ?*Properties = null,
    bs: ?*ByteArrayOutputStream = null,
    isDebug: bool = false,
    // Implements EmailInterface
    const DEBUG: ?*String = String.literal("mail.debug");
    const SMTP_HOST: ?*String = String.literal("mail.smtp.host");
    const SMTP_PORT: ?*String = String.literal("mail.smtp.port");
    const SMTP_USER: ?*String = String.literal("mail.smtp.user");
    const SMTP_RETURN_ADDRESS: ?*String = String.literal("mail.from");
    const SMTP_LOCAL_HOST: ?*String = String.literal("mail.smtp.localhost");

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.msg = null;
        this.properties = null;
        this.bs = null;
        
    }
    

    pub fn create7(from: ?*String, to: ?*String, subject: ?*String, server: ?*String, textBody: ?*String, htmlAttachment: ?*String, contentBase: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit7(from, to, subject, server, textBody, htmlAttachment, contentBase);
        return this;
    }

    pub fn jinit7(this: *Self, from: ?*String, to: ?*String, subject: ?*String, server: ?*String, textBody: ?*String, htmlAttachment: ?*String, contentBase: ?*String) void {
        _ = &this;
        this.initFields();
        this.isDebug = false;
        _ = Inheritance.call(this, "init", .{ from, to, subject, server, textBody, htmlAttachment, contentBase });
    }
    

    pub fn create8(from: ?*String, to: ?*String, subject: ?*String, server: ?*String, textBody: ?*String, htmlAttachment: ?*String, contentBase: ?*String, isDebug: bool) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit8(from, to, subject, server, textBody, htmlAttachment, contentBase, isDebug);
        return this;
    }

    pub fn jinit8(this: *Self, from: ?*String, to: ?*String, subject: ?*String, server: ?*String, textBody: ?*String, htmlAttachment: ?*String, contentBase: ?*String, isDebug: bool) void {
        _ = &this;
        this.initFields();
        this.isDebug = isDebug;
        _ = Inheritance.call(this, "init", .{ from, to, subject, server, textBody, htmlAttachment, contentBase });
    }
    

    // throws Exception
    pub fn init(self: *Self, from: ?*String, to: ?*String, subject: ?*String, server: ?*String, textBody: ?*String, htmlAttachment: ?*String, contentBase: ?*String) void {
        { // try
            const stringValidationUtil: ?*StringValidationUtil = Inheritance.upcast(?*StringValidationUtil, StringValidationUtil.getInstance());
            const mimeBodyParts: []?*MimeBodyPart = array_N67289: { const array_N67289_array = allocator.alloc(?*MimeBodyPart, @intCast((if (!Inheritance.call(stringValidationUtil.?, "isEmpty", .{ htmlAttachment })) @as(i32, 2) else 1))) catch unreachable; @memset(array_N67289_array, null); break :array_N67289 array_N67289_array; };
            mimeBodyParts[@intCast(0)] = Inheritance.upcast(@TypeOf(mimeBodyParts[@intCast(0)]), MimeBodyPart.create());
            _ = Inheritance.call(mimeBodyParts[@intCast(0)].?, "setText", .{ textBody });
            if (!Inheritance.call(stringValidationUtil.?, "isEmpty", .{ htmlAttachment })) {
                const internetHeaders: ?*InternetHeaders = InternetHeaders.create();
                _ = Inheritance.call(internetHeaders.?, "addHeader", .{ String.literal("Content-Type"), String.literal("text/html") });
                if (!Inheritance.call(stringValidationUtil.?, "isEmpty", .{ contentBase })) {
                    _ = Inheritance.call(internetHeaders.?, "addHeader", .{ String.literal("Content-Base"), contentBase });
                }
                mimeBodyParts[@intCast(1)] = Inheritance.upcast(@TypeOf(mimeBodyParts[@intCast(1)]), Inheritance.callStatic(MimeBodyPart, "create2", .{ internetHeaders, htmlAttachment.?.getBytes() }));
            }
            _ = Inheritance.call(self, "init", .{ server, Inheritance.cast(?*Authenticator, null), @constCast(&[_]?*InternetAddress{ Inheritance.upcast(?*InternetAddress, Inheritance.callStatic(InternetAddress, "create1", .{ from })) })[0..], @constCast(&[_]?*InternetAddress{ Inheritance.upcast(?*InternetAddress, Inheritance.callStatic(InternetAddress, "create1", .{ to })) })[0..], Inheritance.cast([]?*InternetAddress, null), Inheritance.cast([]?*InternetAddress, null), subject, mimeBodyParts });
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67919: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67919 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGINGERROR").* })) {
//                 const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, String.literal("emailConstructor"), e });
//             }
//             std.debug.panic("{any}", .{e});
    }
    

    // throws MessagingException
    pub fn init8(self: *Self, server: ?*String, authenticator: ?*Authenticator, addresses_from: []?*InternetAddress, addresses_to: []?*InternetAddress, addresses_cc: []?*InternetAddress, addresses_bcc: []?*InternetAddress, subject: ?*String, mimeBodyParts: []?*MimeBodyPart) void {
        self.properties = Properties.create();
        _ = Inheritance.call(self.properties.?, "put", .{ Email.SMTP_HOST, server });
        { // try
            const hostName: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
            if (Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ hostName })) {
                if (Inheritance.call((jclinit_N68464: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68464 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGINGERROR").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Unable to get HostName so using fake"), self, String.literal("init()") });
                }
                _ = Inheritance.call(self.properties.?, "put", .{ Email.SMTP_LOCAL_HOST, String.literal("FakeHostName") });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68628: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68628 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGINGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Continuing on Exception: Unable to get HostName"), self, String.literal("init()"), e });
//             }
//             _ = Inheritance.call(self.properties.?, "put", .{ Email.SMTP_LOCAL_HOST, String.literal("FakeHostName") });
        if (self.isDebug) {
            _ = Inheritance.call(self.properties.?, "put", .{ Email.DEBUG, String.literal("true") });
        }
        const session: ?*Session = Inheritance.upcast(?*Session, Inheritance.callStatic(Session, "getInstance", .{ self.properties, authenticator }));
        if (self.isDebug) {
            _ = Inheritance.call(session.?, "setDebug", .{ true });
            self.bs = ByteArrayOutputStream.create();
            const printStream: ?*PrintStream = Inheritance.callStatic(PrintStream, "create1", .{ self.bs });
            _ = Inheritance.call(session.?, "setDebugOut", .{ printStream });
        }
        self.msg = Inheritance.callStatic(MimeMessage, "create1", .{ session });
        _ = Inheritance.call(self.msg.?, "addFrom", .{ addresses_from });
        _ = Inheritance.call(self.msg.?, "setRecipients", .{ (jclinit_N69198: { Inheritance.clinit(Message); break :jclinit_N69198 Message.RecipientType; }).TO, addresses_to });
        _ = Inheritance.call(self.msg.?, "setRecipients", .{ (jclinit_N69256: { Inheritance.clinit(Message); break :jclinit_N69256 Message.RecipientType; }).CC, addresses_cc });
        _ = Inheritance.call(self.msg.?, "setRecipients", .{ (jclinit_N69314: { Inheritance.clinit(Message); break :jclinit_N69314 Message.RecipientType; }).BCC, addresses_bcc });
        _ = Inheritance.call(self.msg.?, "setSubject", .{ subject });
        const mimeMultipart: ?*MimeMultipart = MimeMultipart.create();
        {
            var i: i32 = 0;
            while (i < @as(i32, @intCast(mimeBodyParts.len))) : (i += 1) {
            _ = Inheritance.call(mimeMultipart.?, "addBodyPart", .{ mimeBodyParts[@intCast(i)] });
            }
        }
        _ = Inheritance.call(self.msg.?, "setContent", .{ mimeMultipart });
    }
    

    pub fn getMimeMessage(self: *Self) ?*MimeMessage {
        return Inheritance.upcast(?*MimeMessage, self.msg);
    }
    

    pub fn getDebugInfo(self: *Self) ?*String {
        if (self.isDebug) {
            return Inheritance.upcast(?*String, String.plus(String.literal("More Logging Before This To Standard Out: "), Inheritance.callStatic(String, "create1", .{ Object.toString(Object.of(self.bs)) })));
        } else {
            return String.literal("Debugging Is Off");
        }
    }
    

    // throws Exception
    pub fn log(self: *Self) ?*String {
        return Inheritance.upcast(?*String, String.plus(String.literal("\nHashMap: "), Object.toString(Object.of(self.toHashMap()))));
    }
    

    // throws Exception
    pub fn toHashMap(self: *Self) ?*HashMap {
        { // try
            const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N70089: { Inheritance.clinit(EmailData); break :jclinit_N70089 Inheritance.Declaring(EmailData, "SERVER").SERVER; }), Inheritance.cast(?*String, Inheritance.call(self.properties.?, "get", .{ Email.SMTP_HOST })) });
            var addresses: []?*Address = self.msg.?.getFrom();
            if (!Object.isNull(addresses)) {
                {
                    var index: i32 = 0;
                    while (index < @as(i32, @intCast(addresses.len))) : (index += 1) {
                    _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N70261: { Inheritance.clinit(EmailData); break :jclinit_N70261 Inheritance.Declaring(EmailData, "FROM").FROM; }), Object.toString(Object.of(addresses[@intCast(index)])) });
                    }
                }
            }
            addresses = Inheritance.upcast(@TypeOf(addresses), Inheritance.call(self.msg.?, "getRecipients", .{ (jclinit_N70427: { Inheritance.clinit(Message); break :jclinit_N70427 Message.RecipientType; }).TO }));
            if (!Object.isNull(addresses)) {
                {
                    var index: i32 = 0;
                    while (index < @as(i32, @intCast(addresses.len))) : (index += 1) {
                    _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N70500: { Inheritance.clinit(EmailData); break :jclinit_N70500 Inheritance.Declaring(EmailData, "TO").TO; }), Object.toString(Object.of(addresses[@intCast(index)])) });
                    }
                }
            }
            addresses = Inheritance.upcast(@TypeOf(addresses), Inheritance.call(self.msg.?, "getRecipients", .{ (jclinit_N70666: { Inheritance.clinit(Message); break :jclinit_N70666 Message.RecipientType; }).CC }));
            if (!Object.isNull(addresses)) {
                {
                    var index: i32 = 0;
                    while (index < @as(i32, @intCast(addresses.len))) : (index += 1) {
                    _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N70739: { Inheritance.clinit(EmailData); break :jclinit_N70739 Inheritance.Declaring(EmailData, "CC").CC; }), Object.toString(Object.of(addresses[@intCast(index)])) });
                    }
                }
            }
            addresses = Inheritance.upcast(@TypeOf(addresses), Inheritance.call(self.msg.?, "getRecipients", .{ (jclinit_N70905: { Inheritance.clinit(Message); break :jclinit_N70905 Message.RecipientType; }).BCC }));
            if (!Object.isNull(addresses)) {
                {
                    var index: i32 = 0;
                    while (index < @as(i32, @intCast(addresses.len))) : (index += 1) {
                    _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N70978: { Inheritance.clinit(EmailData); break :jclinit_N70978 Inheritance.Declaring(EmailData, "BCC").BCC; }), Object.toString(Object.of(addresses[@intCast(index)])) });
                    }
                }
            }
            _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N71122: { Inheritance.clinit(EmailData); break :jclinit_N71122 Inheritance.Declaring(EmailData, "SUBJECT").SUBJECT; }), self.msg.?.getSubject() });
            const mimeMultipart: ?*MimeMultipart = Inheritance.upcast(?*MimeMultipart, Inheritance.cast(?*MimeMultipart, self.msg.?.getContent()));
            if (!Object.isNull(mimeMultipart)) {
                {
                    var index: i32 = 0;
                    while (Inheritance.arithmetic(.less, index, mimeMultipart.?.getCount())) : (index += 1) {
                    const content: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.receiverOf(Inheritance.call(mimeMultipart.?, "getBodyPart", .{ index }).?, "getContent").getContent()));
                    _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N71341: { Inheritance.clinit(EmailData); break :jclinit_N71341 Inheritance.Declaring(EmailData, "CONTENT").CONTENT; }), content });
                    }
                }
            }
            return Inheritance.upcast(?*HashMap, hashMap);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N71479: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71479 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGINGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("toHashMap()"), e });
//             }
//             std.debug.panic("{any}", .{e});
    }
    

    // throws Exception
    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N71709: { Inheritance.clinit(EmailData); break :jclinit_N71709 Inheritance.Declaring(EmailData, "NAME").NAME; }), self.toHashMap() }));
        return Inheritance.upcast(?*Node, node);
    }
    

    // throws Exception
    pub fn toXmlDoc(self: *Self) ?*Document {
        _ = &self;
        std.debug.panic("{any}", .{exception: { _ = .{ Inheritance.fieldPointer(CommonStrings.getInstance().?, "NOT_IMPLEMENTED").* }; break :exception error.Exception; }});
    }
};

