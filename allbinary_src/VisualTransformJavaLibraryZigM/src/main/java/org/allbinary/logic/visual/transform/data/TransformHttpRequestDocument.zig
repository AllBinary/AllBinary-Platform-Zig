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
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
// const PageContext = @import("javax/servlet/jsp/PageContext.zig").PageContext;
const DomDocumentHelper = @import("org/allbinary/data/tree/dom/document/DomDocumentHelper.zig").DomDocumentHelper;
const XmlDocumentHelper = @import("org/allbinary/data/tree/dom/document/XmlDocumentHelper.zig").XmlDocumentHelper;
const AcceptableResponseGenerator = @import("org/allbinary/logic/communication/http/AcceptableResponseGenerator.zig").AcceptableResponseGenerator;
const WeblisketSession = @import("org/allbinary/logic/communication/http/request/session/WeblisketSession.zig").WeblisketSession;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const SearchRequest = @import("org/allbinary/logic/control/search/SearchRequest.zig").SearchRequest;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const TransformDocumentInterface = @import("org/allbinary/logic/visual/transform/data/TransformDocumentInterface.zig").TransformDocumentInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TransformHttpRequestDocument = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.transform.data.TransformHttpRequestDocument";
    pub const java_interfaces = .{ TransformDocumentInterface };
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    baseNode: ?*Node = null,
    document: ?*Document = null,
    // Implements TransformDocumentInterface
    const language: ?*String = String.literal("en");
    const local: ?*String = String.literal("US");

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.baseNode = null;
        this.document = null;
    }
    

    pub fn create2(pageContext: ?*PageContext, weblisketSession: ?*WeblisketSession) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(pageContext, weblisketSession);
        return this;
    }

    pub fn jinit2(this: *Self, pageContext: ?*PageContext, weblisketSession: ?*WeblisketSession) void {
        _ = &this;
        _ = weblisketSession;
        this.initFields();
        { // try
            const contentType: ?*String = Inheritance.upcast(?*String, Inheritance.call(AcceptableResponseGenerator.getInstance().?, "get", .{ Inheritance.cast(?*HttpServletRequest, pageContext.?.getRequest()) }));
            this.document = Inheritance.upcast(@TypeOf(this.document), DomDocumentHelper.create_Method());
            const contentTypeNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(this.document.?, "createElement", .{ contentType }));
            const languageTypeNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(this.document.?, "createElement", .{ TransformHttpRequestDocument.language }));
            const localTypeNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(this.document.?, "createElement", .{ TransformHttpRequestDocument.local }));
            this.baseNode = localTypeNode;
            _ = Inheritance.call(languageTypeNode.?, "appendChild", .{ localTypeNode });
            _ = Inheritance.call(contentTypeNode.?, "appendChild", .{ languageTypeNode });
            _ = Inheritance.call(this.document.?, "appendChild", .{ contentTypeNode });
            if (Inheritance.call((jclinit_N66766: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66766 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
                _ = Inheritance.call(this.logUtil.?, "putF", .{ this.log(), this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66899: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66899 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(this.logUtil.?, "put", .{ Inheritance.fieldPointer(this.commonStrings.?, "EXCEPTION").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").*, e });
//             }
//             std.debug.panic("{any}", .{e});
    }
    

    pub fn create1(searchRequest: ?*SearchRequest) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(searchRequest);
        return this;
    }

    pub fn jinit1(this: *Self, searchRequest: ?*SearchRequest) void {
        _ = &this;
        this.initFields();
        { // try
            const contentType: ?*String = Inheritance.upcast(?*String, Inheritance.receiver(searchRequest.?, "getContentType").getContentType());
            this.document = Inheritance.upcast(@TypeOf(this.document), DomDocumentHelper.create_Method());
            const contentTypeNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(this.document.?, "createElement", .{ contentType }));
            const languageTypeNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(this.document.?, "createElement", .{ TransformHttpRequestDocument.language }));
            const localTypeNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(this.document.?, "createElement", .{ TransformHttpRequestDocument.local }));
            this.baseNode = localTypeNode;
            _ = Inheritance.call(languageTypeNode.?, "appendChild", .{ localTypeNode });
            _ = Inheritance.call(contentTypeNode.?, "appendChild", .{ languageTypeNode });
            _ = Inheritance.call(this.document.?, "appendChild", .{ contentTypeNode });
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67534: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67534 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(this.logUtil.?, "put", .{ Inheritance.fieldPointer(this.commonStrings.?, "EXCEPTION").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").*, e });
//             }
//             std.debug.panic("{any}", .{e});
    }
    

    pub fn getBaseNode(self: *Self) ?*Node {
        return Inheritance.upcast(?*Node, self.baseNode);
    }
    

    pub fn getDoc(self: *Self) ?*Document {
        return Inheritance.upcast(?*Document, self.document);
    }
    

    // throws Exception
    pub fn log(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        if (!Object.isNull(self.baseNode)) {
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("BaseNode: ") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ self.baseNode.?.getNodeName() });
        } else {
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Log-Error: BaseNode is Null") });
        }
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("\nDocument: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.callStatic(XmlDocumentHelper, "toString", .{ self.document }) });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
};

