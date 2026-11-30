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
// package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const Validation = @import("org/allbinary/logic/control/validate/Validation.zig").Validation;
const ValidationInterface = @import("org/allbinary/logic/control/validate/ValidationInterface.zig").ValidationInterface;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StyleData = @import("org/allbinary/logic/visual/dhtml/style/StyleData.zig").StyleData;
const StylesData = @import("org/allbinary/logic/visual/dhtml/style/StylesData.zig").StylesData;
const StylesValidationFactory = @import("org/allbinary/logic/visual/dhtml/style/StylesValidationFactory.zig").StylesValidationFactory;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const CssStyleValidation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation";
    base: Validation = undefined,
    logUtil: ?*LogUtil = null,
    cssStyleElementVector: ?*BasicArrayList = null,
    // Implements DomNodeInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
    }
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.cssStyleElementVector = Inheritance.upcast(@TypeOf(this.cssStyleElementVector), BasicArrayListD.create());
        Inheritance.bindOverrides(this);
    }
    

    pub fn create1__Document(document: ?*Document) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__Document(document);
        return this;
    }

    pub fn jinit1__Document(this: *Self, document: ?*Document) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.cssStyleElementVector = Inheritance.upcast(@TypeOf(this.cssStyleElementVector), Inheritance.call(StylesValidationFactory.getInstance().?, "getInstance", .{ document }));
        Inheritance.bindOverrides(this);
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create1__HashMap(hashMap: ?*HashMap) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__HashMap(hashMap);
        return this;
    }

    pub fn jinit1__HashMap(this: *Self, hashMap: ?*HashMap) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.cssStyleElementVector = Inheritance.upcast(@TypeOf(this.cssStyleElementVector), Inheritance.callStatic(StylesValidationFactory, "getInstance", .{ hashMap }));
        Inheritance.bindOverrides(this);
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        { // try
            var isValid_: ?*Boolean = Inheritance.upcast(?*Boolean, (jclinit_N66539: { Inheritance.clinit(Boolean); break :jclinit_N66539 Inheritance.Declaring(Boolean, "TRUE").TRUE; }));
            if (Inheritance.call((jclinit_N66581: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66581 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
            }
            const size: i32 = self.cssStyleElementVector.?.size();
            {
                var i: i32 = 0;
                while (i < size) : (i += 1) {
                const styleValidationInterface: ?*ValidationInterface = Inheritance.upcast(?*ValidationInterface, Inheritance.cast(?*ValidationInterface, Inheritance.call(self.cssStyleElementVector.?, "get", .{ i })));
                if (!Inheritance.receiverOf(styleValidationInterface.?.isValid().?, "booleanValue").booleanValue()) {
                    isValid_ = Inheritance.upcast(@TypeOf(isValid_), (jclinit_N66871: { Inheritance.clinit(Boolean); break :jclinit_N66871 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
                }
                }
            }
            if (Inheritance.call((jclinit_N66968: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66968 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("End: "), isValid_), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
            }
            return Inheritance.upcast(?*Boolean, isValid_);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67119: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67119 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to validate form"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").*, e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67234: { Inheritance.clinit(Boolean); break :jclinit_N67234 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn validationInfo(self: *Self) ?*String {
        _ = &self;
        { // try
            const stringBuffer: ?*StringMaker = StringMaker.create();
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67392: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67392 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to generate validation error info"), self, String.literal("validationInfo()"), e });
//             }
//             return String.literal("Error Validating Form");
    }
    

    pub fn toValidationInfoDoc(self: *Self) ?*Document {
        _ = &self;
        return null;
    }
    

    pub fn toValidationInfoNode(self: *Self, document: ?*Document) ?*Node {
        _ = document;
        _ = &self;
        return null;
    }
    

    // throws Exception
    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ Inheritance.fieldPointer(StylesData.getInstance().?, "NAME").* }));
        const styleNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ Inheritance.fieldPointer(StyleData.getInstance().?, "NAME").* }));
        _ = Inheritance.call(node.?, "appendChild", .{ styleNode });
        const size: i32 = self.cssStyleElementVector.?.size();
        {
            var i: i32 = 0;
            while (i < size) : (i += 1) {
            const styleDomNodeInterface: ?*DomNodeInterface = Inheritance.upcast(?*DomNodeInterface, Inheritance.cast(?*DomNodeInterface, Inheritance.call(self.cssStyleElementVector.?, "get", .{ i })));
            _ = Inheritance.call(styleNode.?, "appendChild", .{ Inheritance.call(styleDomNodeInterface.?, "toXmlNode", .{ document }) });
            }
        }
        return Inheritance.upcast(?*Node, node);
    }
};

