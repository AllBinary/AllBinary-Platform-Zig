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
// package org.allbinary.business.user.address

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const Set = @import("java/util/Set.zig").Set;
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
const DomNodeHelper = @import("org/allbinary/data/tree/dom/DomNodeHelper.zig").DomNodeHelper;
const DomSearchHelper = @import("org/allbinary/data/tree/dom/DomSearchHelper.zig").DomSearchHelper;
const ModDomHelper = @import("org/allbinary/data/tree/dom/ModDomHelper.zig").ModDomHelper;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const StreetAddressData = @import("org/allbinary/business/user/address/StreetAddressData.zig").StreetAddressData;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const StreetAddress = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.address.StreetAddress";
    logUtil: ?*LogUtil = null,
    id: ?*String = null,
    name: ?*String = null,
    street: ?*String = null,
    city: ?*String = null,
    state: ?*String = null,
    code: ?*String = null,
    country: ?*String = null,
    isDefault_Field: bool = false,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        
        
        
        
        
        
        this.isDefault_Field = false;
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
        this.initFields();
    }
    

    pub fn create1__Node(node: ?*Node) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__Node(node);
        return this;
    }

    pub fn jinit1__Node(this: *Self, node: ?*Node) void {
        _ = &this;
        this.initFields();
        const nameNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ (jclinit_N66424: { Inheritance.clinit(StreetAddressData); break :jclinit_N66424 Inheritance.Declaring(StreetAddressData, "NAME").NAME; }), node.?.getChildNodes() }));
        this.name = Inheritance.upcast(@TypeOf(this.name), Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ nameNode }));
        const streetNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ (jclinit_N66556: { Inheritance.clinit(StreetAddressData); break :jclinit_N66556 Inheritance.Declaring(StreetAddressData, "STREET").STREET; }), node.?.getChildNodes() }));
        this.street = Inheritance.upcast(@TypeOf(this.street), Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ streetNode }));
        const cityNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ (jclinit_N66688: { Inheritance.clinit(StreetAddressData); break :jclinit_N66688 Inheritance.Declaring(StreetAddressData, "CITY").CITY; }), node.?.getChildNodes() }));
        this.city = Inheritance.upcast(@TypeOf(this.city), Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ cityNode }));
        const stateNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ (jclinit_N66820: { Inheritance.clinit(StreetAddressData); break :jclinit_N66820 Inheritance.Declaring(StreetAddressData, "STATE").STATE; }), node.?.getChildNodes() }));
        this.state = Inheritance.upcast(@TypeOf(this.state), Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ stateNode }));
        const codeNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ (jclinit_N66952: { Inheritance.clinit(StreetAddressData); break :jclinit_N66952 Inheritance.Declaring(StreetAddressData, "CODE").CODE; }), node.?.getChildNodes() }));
        this.code = Inheritance.upcast(@TypeOf(this.code), Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ codeNode }));
        const countryNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ (jclinit_N67084: { Inheritance.clinit(StreetAddressData); break :jclinit_N67084 Inheritance.Declaring(StreetAddressData, "COUNTRY").COUNTRY; }), node.?.getChildNodes() }));
        this.country = Inheritance.upcast(@TypeOf(this.country), Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ countryNode }));
        _ = this.log();
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create1__StreetAddress(streetAddress: ?*StreetAddress) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__StreetAddress(streetAddress);
        return this;
    }

    pub fn jinit1__StreetAddress(this: *Self, streetAddress: ?*StreetAddress) void {
        _ = &this;
        this.initFields();
        this.id = Inheritance.upcast(@TypeOf(this.id), streetAddress.?.getId());
        this.name = Inheritance.upcast(@TypeOf(this.name), streetAddress.?.getName());
        this.street = Inheritance.upcast(@TypeOf(this.street), streetAddress.?.getStreet());
        this.city = Inheritance.upcast(@TypeOf(this.city), streetAddress.?.getCity());
        this.state = Inheritance.upcast(@TypeOf(this.state), streetAddress.?.getState());
        this.code = Inheritance.upcast(@TypeOf(this.code), streetAddress.?.getCode());
        this.country = Inheritance.upcast(@TypeOf(this.country), streetAddress.?.getCountry());
        this.isDefault_Field = streetAddress.?.isDefault();
        _ = this.log();
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create1__HttpServletRequest(request: ?*HttpServletRequest) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__HttpServletRequest(request);
        return this;
    }

    pub fn jinit1__HttpServletRequest(this: *Self, request: ?*HttpServletRequest) void {
        _ = &this;
        this.initFields();
        _ = Inheritance.call(this, "setId", .{ Inheritance.call(request.?, "getParameter", .{ (jclinit_N67633: { Inheritance.clinit(StreetAddressData); break :jclinit_N67633 Inheritance.Declaring(StreetAddressData, "ID").ID; }) }) });
        _ = Inheritance.call(this, "setName", .{ Inheritance.call(request.?, "getParameter", .{ (jclinit_N67686: { Inheritance.clinit(StreetAddressData); break :jclinit_N67686 Inheritance.Declaring(StreetAddressData, "NAME").NAME; }) }) });
        _ = Inheritance.call(this, "setStreet", .{ Inheritance.call(request.?, "getParameter", .{ (jclinit_N67739: { Inheritance.clinit(StreetAddressData); break :jclinit_N67739 Inheritance.Declaring(StreetAddressData, "STREET").STREET; }) }) });
        _ = Inheritance.call(this, "setCity", .{ Inheritance.call(request.?, "getParameter", .{ (jclinit_N67792: { Inheritance.clinit(StreetAddressData); break :jclinit_N67792 Inheritance.Declaring(StreetAddressData, "CITY").CITY; }) }) });
        _ = Inheritance.call(this, "setState", .{ Inheritance.call(request.?, "getParameter", .{ (jclinit_N67845: { Inheritance.clinit(StreetAddressData); break :jclinit_N67845 Inheritance.Declaring(StreetAddressData, "STATE").STATE; }) }) });
        _ = Inheritance.call(this, "setCode", .{ Inheritance.call(request.?, "getParameter", .{ (jclinit_N67898: { Inheritance.clinit(StreetAddressData); break :jclinit_N67898 Inheritance.Declaring(StreetAddressData, "CODE").CODE; }) }) });
        _ = Inheritance.call(this, "setCountry", .{ Inheritance.call(request.?, "getParameter", .{ (jclinit_N67951: { Inheritance.clinit(StreetAddressData); break :jclinit_N67951 Inheritance.Declaring(StreetAddressData, "COUNTRY").COUNTRY; }) }) });
        _ = this.log();
    }
    

    pub fn create6(name: ?*String, street: ?*String, city: ?*String, state: ?*String, code: ?*String, country: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit6(name, street, city, state, code, country);
        return this;
    }

    pub fn jinit6(this: *Self, name: ?*String, street: ?*String, city: ?*String, state: ?*String, code: ?*String, country: ?*String) void {
        _ = &this;
        this.initFields();
        this.name = name;
        this.street = street;
        this.city = city;
        this.state = state;
        this.code = code;
        this.country = country;
        _ = this.log();
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create1__HashMap(address: ?*HashMap) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__HashMap(address);
        return this;
    }

    pub fn jinit1__HashMap(this: *Self, address: ?*HashMap) void {
        _ = &this;
        this.initFields();
        this.id = Inheritance.upcast(@TypeOf(this.id), Inheritance.cast(?*String, Inheritance.call(address.?, "get", .{ (jclinit_N68426: { Inheritance.clinit(StreetAddressData); break :jclinit_N68426 Inheritance.Declaring(StreetAddressData, "ID").ID; }) })));
        this.name = Inheritance.upcast(@TypeOf(this.name), Inheritance.cast(?*String, Inheritance.call(address.?, "get", .{ (jclinit_N68493: { Inheritance.clinit(StreetAddressData); break :jclinit_N68493 Inheritance.Declaring(StreetAddressData, "NAME").NAME; }) })));
        this.street = Inheritance.upcast(@TypeOf(this.street), Inheritance.cast(?*String, Inheritance.call(address.?, "get", .{ (jclinit_N68560: { Inheritance.clinit(StreetAddressData); break :jclinit_N68560 Inheritance.Declaring(StreetAddressData, "STREET").STREET; }) })));
        this.city = Inheritance.upcast(@TypeOf(this.city), Inheritance.cast(?*String, Inheritance.call(address.?, "get", .{ (jclinit_N68627: { Inheritance.clinit(StreetAddressData); break :jclinit_N68627 Inheritance.Declaring(StreetAddressData, "CITY").CITY; }) })));
        this.state = Inheritance.upcast(@TypeOf(this.state), Inheritance.cast(?*String, Inheritance.call(address.?, "get", .{ (jclinit_N68694: { Inheritance.clinit(StreetAddressData); break :jclinit_N68694 Inheritance.Declaring(StreetAddressData, "STATE").STATE; }) })));
        this.code = Inheritance.upcast(@TypeOf(this.code), Inheritance.cast(?*String, Inheritance.call(address.?, "get", .{ (jclinit_N68761: { Inheritance.clinit(StreetAddressData); break :jclinit_N68761 Inheritance.Declaring(StreetAddressData, "CODE").CODE; }) })));
        this.country = Inheritance.upcast(@TypeOf(this.country), Inheritance.cast(?*String, Inheritance.call(address.?, "get", .{ (jclinit_N68828: { Inheritance.clinit(StreetAddressData); break :jclinit_N68828 Inheritance.Declaring(StreetAddressData, "COUNTRY").COUNTRY; }) })));
        const def: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(address.?, "get", .{ (jclinit_N68888: { Inheritance.clinit(StreetAddressData); break :jclinit_N68888 Inheritance.Declaring(StreetAddressData, "DEFAULT").DEFAULT; }) })));
        if (!Object.isNull(def) and Inheritance.call(def.?, "compareTo", .{ (jclinit_N68975: { Inheritance.clinit(StreetAddressData); break :jclinit_N68975 Inheritance.Declaring(StreetAddressData, "DEFAULT").DEFAULT; }) }) == 0) {
            this.isDefault_Field = true;
        } else {
            this.isDefault_Field = false;
        }
        _ = this.log();
    }
    

    pub fn log(self: *Self) void {
        if (Inheritance.call((jclinit_N69136: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69136 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Created Address: \n"), self.toHashMap()), self, String.literal("log") });
        }
    }
    

    pub fn setId(self: *Self, id: ?*String) void {
        self.id = id;
    }
    

    pub fn setName(self: *Self, name: ?*String) void {
        self.name = name;
    }
    

    pub fn setStreet(self: *Self, value: ?*String) void {
        self.street = value;
    }
    

    pub fn setCity(self: *Self, value: ?*String) void {
        self.city = value;
    }
    

    pub fn setState(self: *Self, value: ?*String) void {
        self.state = value;
    }
    

    pub fn setCode(self: *Self, value: ?*String) void {
        self.code = value;
    }
    

    pub fn setCountry(self: *Self, value: ?*String) void {
        self.country = value;
    }
    

    pub fn getName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.name);
    }
    

    pub fn getStreet(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.street);
    }
    

    pub fn getCity(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.city);
    }
    

    pub fn getState(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.state);
    }
    

    pub fn getCode(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.code);
    }
    

    pub fn getCountry(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.country);
    }
    

    pub fn getId(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.id);
    }
    

    pub fn isDefault(self: *Self) bool {
        return self.isDefault_Field;
    }
    

    pub fn isEmpty(self: *Self) ?*Boolean {
        const EMPTY_STRING: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        if (Object.isNull(self.getName()) and Inheritance.call(self.getName().?, "compareTo", .{ EMPTY_STRING }) == 0 and Object.isNull(self.getStreet()) and Inheritance.call(self.getStreet().?, "compareTo", .{ EMPTY_STRING }) == 0 and Object.isNull(self.getCity()) and Inheritance.call(self.getCity().?, "compareTo", .{ EMPTY_STRING }) == 0 and Object.isNull(self.getState()) and Inheritance.call(self.getState().?, "compareTo", .{ EMPTY_STRING }) == 0 and Object.isNull(self.getCode()) and Inheritance.call(self.getCode().?, "compareTo", .{ EMPTY_STRING }) == 0 and Object.isNull(self.getCountry()) and Inheritance.call(self.getCountry().?, "compareTo", .{ EMPTY_STRING }) == 0) {
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N70616: { Inheritance.clinit(Boolean); break :jclinit_N70616 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
        }
        return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N70639: { Inheritance.clinit(Boolean); break :jclinit_N70639 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        const EMPTY_STRING: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        if (Object.isNull(self.getName()) or Inheritance.call(self.getName().?, "compareTo", .{ EMPTY_STRING }) == 0 or Object.isNull(self.getStreet()) or Inheritance.call(self.getStreet().?, "compareTo", .{ EMPTY_STRING }) == 0 or Object.isNull(self.getCity()) or Inheritance.call(self.getCity().?, "compareTo", .{ EMPTY_STRING }) == 0 or Object.isNull(self.getState()) or Inheritance.call(self.getState().?, "compareTo", .{ EMPTY_STRING }) == 0 or Object.isNull(self.getCode()) or Inheritance.call(self.getCode().?, "compareTo", .{ EMPTY_STRING }) == 0 or Object.isNull(self.getCountry()) or Inheritance.call(self.getCountry().?, "compareTo", .{ EMPTY_STRING }) == 0) {
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N71158: { Inheritance.clinit(Boolean); break :jclinit_N71158 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
        }
        return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N71181: { Inheritance.clinit(Boolean); break :jclinit_N71181 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
    }
    

    pub fn validationInfo(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Address Failed To Validate - All fields must contain data.<br></br>") });
        const stringValidationUtil: ?*StringValidationUtil = Inheritance.upcast(?*StringValidationUtil, StringValidationUtil.getInstance());
        if (!Inheritance.call(stringValidationUtil.?, "isValidRequired", .{ self.getName(), (jclinit_N71379: { Inheritance.clinit(StreetAddressData); break :jclinit_N71379 Inheritance.Declaring(StreetAddressData, "MIN").MIN; }), (jclinit_N71395: { Inheritance.clinit(StreetAddressData); break :jclinit_N71395 Inheritance.Declaring(StreetAddressData, "MAX").MAX; }) })) {
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Please enter a valid name") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br></br>") });
        }
        if (!Inheritance.call(stringValidationUtil.?, "isValidRequired", .{ self.getStreet(), (jclinit_N71511: { Inheritance.clinit(StreetAddressData); break :jclinit_N71511 Inheritance.Declaring(StreetAddressData, "MIN").MIN; }), (jclinit_N71527: { Inheritance.clinit(StreetAddressData); break :jclinit_N71527 Inheritance.Declaring(StreetAddressData, "MAX").MAX; }) })) {
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Please enter a valid street") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br></br>") });
        }
        if (!Inheritance.call(stringValidationUtil.?, "isValidRequired", .{ self.getCity(), (jclinit_N71643: { Inheritance.clinit(StreetAddressData); break :jclinit_N71643 Inheritance.Declaring(StreetAddressData, "MIN").MIN; }), (jclinit_N71659: { Inheritance.clinit(StreetAddressData); break :jclinit_N71659 Inheritance.Declaring(StreetAddressData, "MAX").MAX; }) })) {
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Please enter a valid city") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br></br>") });
        }
        if (!Inheritance.call(stringValidationUtil.?, "isValidRequired", .{ self.getState(), (jclinit_N71775: { Inheritance.clinit(StreetAddressData); break :jclinit_N71775 Inheritance.Declaring(StreetAddressData, "MIN").MIN; }), (jclinit_N71791: { Inheritance.clinit(StreetAddressData); break :jclinit_N71791 Inheritance.Declaring(StreetAddressData, "MAX").MAX; }) })) {
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Please enter a valid state") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br></br>") });
        }
        if (!Inheritance.call(stringValidationUtil.?, "isValidRequired", .{ self.getCode(), (jclinit_N71907: { Inheritance.clinit(StreetAddressData); break :jclinit_N71907 Inheritance.Declaring(StreetAddressData, "MIN").MIN; }), (jclinit_N71923: { Inheritance.clinit(StreetAddressData); break :jclinit_N71923 Inheritance.Declaring(StreetAddressData, "MAX").MAX; }) })) {
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Please enter a valid zipcode") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br></br>") });
        }
        if (!Inheritance.call(stringValidationUtil.?, "isValidRequired", .{ self.getCountry(), (jclinit_N72039: { Inheritance.clinit(StreetAddressData); break :jclinit_N72039 Inheritance.Declaring(StreetAddressData, "MIN").MIN; }), (jclinit_N72055: { Inheritance.clinit(StreetAddressData); break :jclinit_N72055 Inheritance.Declaring(StreetAddressData, "MAX").MAX; }) })) {
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Please enter a valid country") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br></br>") });
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
    

    pub fn toValidationInfoDoc(self: *Self) ?*Document {
        _ = &self;
        return null;
    }
    

    pub fn toValidationInfoNode(self: *Self, document: ?*Document) ?*Node {
        { // try
            const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ (jclinit_N72259: { Inheritance.clinit(StreetAddressData); break :jclinit_N72259 Inheritance.Declaring(StreetAddressData, "FORM").FORM; }) }));
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.call(self, "toXmlNode", .{ document }) });
            return Inheritance.upcast(?*Node, node);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N72372: { Inheritance.clinit(LogConfigTypes); break :jclinit_N72372 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGINGERROR").* })) {
//                 const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, String.literal("toValidationInfoNode"), e });
//             }
//             return null;
    }
    

    pub fn toHashMap(self: *Self) ?*HashMap {
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N72685: { Inheritance.clinit(StreetAddressData); break :jclinit_N72685 Inheritance.Declaring(StreetAddressData, "ID").ID; }), self.id });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N72735: { Inheritance.clinit(StreetAddressData); break :jclinit_N72735 Inheritance.Declaring(StreetAddressData, "NAME").NAME; }), self.name });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N72785: { Inheritance.clinit(StreetAddressData); break :jclinit_N72785 Inheritance.Declaring(StreetAddressData, "STREET").STREET; }), self.street });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N72835: { Inheritance.clinit(StreetAddressData); break :jclinit_N72835 Inheritance.Declaring(StreetAddressData, "CITY").CITY; }), self.city });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N72885: { Inheritance.clinit(StreetAddressData); break :jclinit_N72885 Inheritance.Declaring(StreetAddressData, "STATE").STATE; }), self.state });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N72935: { Inheritance.clinit(StreetAddressData); break :jclinit_N72935 Inheritance.Declaring(StreetAddressData, "CODE").CODE; }), self.code });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N72985: { Inheritance.clinit(StreetAddressData); break :jclinit_N72985 Inheritance.Declaring(StreetAddressData, "COUNTRY").COUNTRY; }), self.country });
        return Inheritance.upcast(?*HashMap, hashMap);
    }
    

    // throws Exception
    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, self.toHashMap());
        const keySet: ?*Set = Inheritance.upcast(?*Set, hashMap.?.keySet());
        const keyArray: []?Object = keySet.?.toArray();
        const size: i32 = @as(i32, @intCast(keyArray.len));
        const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ (jclinit_N73300: { Inheritance.clinit(StreetAddressData); break :jclinit_N73300 Inheritance.Declaring(StreetAddressData, "ADDRESS").ADDRESS; }) }));
        {
            var i: i32 = 0;
            while (i < size) : (i += 1) {
            const name: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, keyArray[@intCast(i)]));
            const value: ?*String = Inheritance.upcast(?*String, Inheritance.call(stringUtil.?, "getNonNull", .{ Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ name })) }));
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, name, value }) });
            }
        }
        return Inheritance.upcast(?*Node, node);
    }
};

