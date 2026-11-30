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
// package views.admin.inventory

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StoreFrontFactory = @import("org/allbinary/business/context/modules/storefront/StoreFrontFactory.zig").StoreFrontFactory;
const StoreFrontInterface = @import("org/allbinary/business/context/modules/storefront/StoreFrontInterface.zig").StoreFrontInterface;
const BasicItemData = @import("org/allbinary/business/user/commerce/inventory/item/BasicItemData.zig").BasicItemData;
const BasicItemValidation = @import("org/allbinary/business/user/commerce/inventory/item/BasicItemValidation.zig").BasicItemValidation;
const MoneyException = @import("org/allbinary/business/user/commerce/money/MoneyException.zig").MoneyException;
const InventoryEntityFactory = @import("org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.zig").InventoryEntityFactory;
const GLOBALS2 = @import("org/allbinary/globals/GLOBALS2.zig").GLOBALS2;
const URLGLOBALS = @import("org/allbinary/globals/URLGLOBALS.zig").URLGLOBALS;
const HttpFileUploadUtil = @import("org/allbinary/logic/communication/http/file/upload/HttpFileUploadUtil.zig").HttpFileUploadUtil;
const UploadMediaSingleton = @import("org/allbinary/logic/communication/http/file/upload/media/UploadMediaSingleton.zig").UploadMediaSingleton;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ValidationComponentInterface = @import("org/allbinary/logic/control/validate/ValidationComponentInterface.zig").ValidationComponentInterface;
const AbFile = @import("org/allbinary/logic/io/file/AbFile.zig").AbFile;
const FileData = @import("org/allbinary/logic/io/file/FileData.zig").FileData;
const AbPathData = @import("org/allbinary/logic/io/path/AbPathData.zig").AbPathData;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const CommonLabels = @import("org/allbinary/string/CommonLabels.zig").CommonLabels;
const FileItem = @import("org/apache/commons/fileupload/FileItem.zig").FileItem;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const InventoryItemView = @import("views/admin/inventory/InventoryItemView.zig").InventoryItemView;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AddFileValidationView = struct {
    const Self = @This();
    pub const java_name = "views.admin.inventory.AddFileValidationView";
    base: InventoryItemView = undefined,
    logUtil: ?*LogUtil = null,
    basicItemData: ?*BasicItemData = null,
    // Implements ValidationComponentInterface
    const ADDPRODUCT: ?*String = String.literal("Add Product");
    var NEXTSTEP: ?*String = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NEXTSTEP = Inheritance.upcast(?*String, String.plus(Inheritance.fieldPointer(CommonLabels.getInstance().?, "NEXT").*, String.literal(" Step")));
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(InventoryItemView);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.basicItemData = Inheritance.upcast(?*BasicItemData, BasicItemData.getInstance());
    }
    

    pub fn create1(transformInfoInterface: ?*TransformInfoInterface) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(transformInfoInterface);
        return this;
    }

    pub fn jinit1(this: *Self, transformInfoInterface: ?*TransformInfoInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ transformInfoInterface });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        { // try
            const command: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap().?, "get", .{ (jclinit_N66841: { Inheritance.clinit(GLOBALS2); break :jclinit_N66841 Inheritance.Declaring(GLOBALS2, "ADMINCOMMAND").ADMINCOMMAND; }) })));
            if (Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ command }) or (Inheritance.call(command.?, "compareTo", .{ AddFileValidationView.ADDPRODUCT }) != 0 and Inheritance.call(command.?, "compareTo", .{ AddFileValidationView.NEXTSTEP }) != 0)) {
                if (Inheritance.call((jclinit_N67031: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67031 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    const stringBuffer: ?*StringMaker = StringMaker.create();
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Invalid AdminCommand: ") });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ command });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" must be: ") });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ AddFileValidationView.ADDPRODUCT });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" or ") });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ AddFileValidationView.NEXTSTEP });
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
                }
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67379: { Inheritance.clinit(Boolean); break :jclinit_N67379 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            const basicItemValidation: ?*BasicItemValidation = Inheritance.callStatic(BasicItemValidation, "create1", .{ Inheritance.fieldPointer(self, "itemInterface").* });
            if (Object.same(Inheritance.receiver(basicItemValidation.?, "isValid").isValid(), (jclinit_N67475: { Inheritance.clinit(Boolean); break :jclinit_N67475 Inheritance.Declaring(Boolean, "FALSE").FALSE; }))) {
                if (Inheritance.call((jclinit_N67507: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67507 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.receiver(basicItemValidation.?, "validationInfo").validationInfo(), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
                }
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67626: { Inheritance.clinit(Boolean); break :jclinit_N67626 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            const storeFrontInterface: ?*StoreFrontInterface = Inheritance.upcast(?*StoreFrontInterface, Inheritance.callStatic(StoreFrontFactory, "getInstance", .{ Inheritance.receiverOf(Inheritance.receiver(self, "getWeblisketSession").getWeblisketSession().?, "getStoreName").getStoreName() }));
            _ = Inheritance.call(Inheritance.fieldPointer(self, "itemInterface").*.?, "setCategory", .{ Inheritance.plus(Inheritance.receiver(storeFrontInterface.?, "getCategoryPath").getCategoryPath(), Inheritance.receiverOf(Inheritance.fieldPointer(self, "itemInterface").*.?, "getCategory").getCategory()) });
            const fullCategory: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ URLGLOBALS.getWebappPath() }).?, "append", .{ Inheritance.receiver(storeFrontInterface.?, "getCurrentHostNamePath").getCurrentHostNamePath() }).?, "append", .{ Inheritance.receiverOf(Inheritance.fieldPointer(self, "itemInterface").*.?, "getCategory").getCategory() }))));
            const categoryFile: ?*AbFile = Inheritance.upcast(?*AbFile, Inheritance.callStatic(AbFile, "createAbFile", .{ fullCategory }));
            if (!categoryFile.?.isDirectory()) {
                if (Inheritance.call((jclinit_N68009: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68009 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Category Does Not Exist: "), fullCategory), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
                }
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68129: { Inheritance.clinit(Boolean); break :jclinit_N68129 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (!Object.isNull(Inheritance.call(Inheritance.receiverOf(InventoryEntityFactory.getInstance().?, "getInventoryEntityInstance").getInventoryEntityInstance().?, "getItem", .{ Inheritance.receiverOf(Inheritance.fieldPointer(self, "itemInterface").*.?, "getId").getId() }))) {
                if (Inheritance.call((jclinit_N68229: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68229 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Item Already Exists"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
                }
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68336: { Inheritance.clinit(Boolean); break :jclinit_N68336 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            const imageFileItemObject: ?Object = Inheritance.upcast(?Object, Inheritance.call(Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap().?, "get", .{ Inheritance.fieldPointer(self.basicItemData.?, "IMAGE").* }));
            if (Inheritance.call(HttpFileUploadUtil.getInstance().?, "isValid", .{ imageFileItemObject })) {
                const fileItem: ?*FileItem = Inheritance.upcast(?*FileItem, Inheritance.cast(?*FileItem, imageFileItemObject));
                const fileName: ?*String = Inheritance.upcast(?*String, fileItem.?.getName());
                const size: i64 = fileItem.?.getSize();
                _ = Inheritance.callStatic(HttpFileUploadUtil, "log", .{ fileItem });
                if (Object.same(Inheritance.call(self, "isValid", .{ fileName, size }), (jclinit_N68661: { Inheritance.clinit(Boolean); break :jclinit_N68661 Inheritance.Declaring(Boolean, "FALSE").FALSE; }))) {
                    return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68686: { Inheritance.clinit(Boolean); break :jclinit_N68686 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
                }
            }
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68712: { Inheritance.clinit(Boolean); break :jclinit_N68712 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68751: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68751 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Exception in validation"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").*, e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68866: { Inheritance.clinit(Boolean); break :jclinit_N68866 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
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
    

    pub fn validationInfo(self: *Self) ?*String {
        { // try
            const stringBuffer: ?*StringMaker = StringMaker.create();
            const command: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap().?, "get", .{ (jclinit_N69110: { Inheritance.clinit(GLOBALS2); break :jclinit_N69110 Inheritance.Declaring(GLOBALS2, "ADMINCOMMAND").ADMINCOMMAND; }) })));
            if (Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ command }) or (Inheritance.call(command.?, "compareTo", .{ AddFileValidationView.ADDPRODUCT }) != 0 and Inheritance.call(command.?, "compareTo", .{ AddFileValidationView.NEXTSTEP }) != 0)) {
                return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*));
            }
            const basicItemValidation: ?*BasicItemValidation = Inheritance.callStatic(BasicItemValidation, "create1", .{ Inheritance.fieldPointer(self, "itemInterface").* });
            if (Object.same(Inheritance.receiver(basicItemValidation.?, "isValid").isValid(), (jclinit_N69397: { Inheritance.clinit(Boolean); break :jclinit_N69397 Inheritance.Declaring(Boolean, "FALSE").FALSE; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.receiver(basicItemValidation.?, "validationInfo").validationInfo() });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br/>") });
            }
            const storeFrontInterface: ?*StoreFrontInterface = Inheritance.upcast(?*StoreFrontInterface, Inheritance.callStatic(StoreFrontFactory, "getInstance", .{ Inheritance.receiverOf(Inheritance.receiver(self, "getWeblisketSession").getWeblisketSession().?, "getStoreName").getStoreName() }));
            const fullCategory: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ URLGLOBALS.getWebappPath() }).?, "append", .{ Inheritance.receiver(storeFrontInterface.?, "getCurrentHostNamePath").getCurrentHostNamePath() }).?, "append", .{ Inheritance.receiverOf(Inheritance.fieldPointer(self, "itemInterface").*.?, "getCategory").getCategory() }))));
            if (Inheritance.call((jclinit_N69694: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69694 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Category: "), fullCategory), self, String.literal("validationInfo()") });
            }
            const categoryFile: ?*AbFile = Inheritance.upcast(?*AbFile, Inheritance.callStatic(AbFile, "createAbFile", .{ fullCategory }));
            if (!categoryFile.?.isDirectory()) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Category ") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.receiverOf(Inheritance.fieldPointer(self, "itemInterface").*.?, "getCategory").getCategory() });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" does not exist.<br />") });
            }
            { // try
                if (!Object.isNull(Inheritance.call(Inheritance.receiverOf(InventoryEntityFactory.getInstance().?, "getInventoryEntityInstance").getInventoryEntityInstance().?, "getItem", .{ Inheritance.receiverOf(Inheritance.fieldPointer(self, "itemInterface").*.?, "getId").getId() }))) {
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Id is already in use. Refresh the page for a valid id.<br/>") });
                }
            }
            // catch (MoneyException e):
//                 if (Inheritance.call((jclinit_N70108: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70108 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
//                     _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Existing Item With MoneyException"), self, String.literal("validationInfo()") });
//                 }
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap().?, "get", .{ Inheritance.fieldPointer(self.basicItemData.?, "IMAGE").* }));
            if (Inheritance.call(HttpFileUploadUtil.getInstance().?, "isValid", .{ anyType })) {
                const fileItem: ?*FileItem = Inheritance.upcast(?*FileItem, Inheritance.cast(?*FileItem, anyType));
                const fileName: ?*String = Inheritance.upcast(?*String, fileItem.?.getName());
                const fileItemFieldName: ?*String = Inheritance.upcast(?*String, fileItem.?.getFieldName());
                const size: i64 = fileItem.?.getSize();
                _ = Inheritance.call(self, "validationInfo", .{ stringBuffer, fileName, fileItemFieldName, size });
            }
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N70594: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70594 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to generate validation error info"), self, String.literal("validationInfo()"), e });
//             }
//             return String.literal("Error Getting Validation Info");
    }
    

    // throws Exception
    pub fn isValid2(self: *Self, fileName: ?*String, size: i64) ?*Boolean {
        const fileData: ?*FileData = Inheritance.upcast(?*FileData, FileData.getInstance());
        if (Inheritance.arithmetic(.greater, size, Inheritance.fieldPointer(fileData.?, "MINIMAGEFILESIZE").*)) {
            if (Inheritance.arithmetic(.less, size, Inheritance.fieldPointer(fileData.?, "MAXIMAGEFILESIZE").*)) {
                if (!Inheritance.call(StringValidationUtil.getInstance().?, "isValidRequired", .{ fileName, Inheritance.fieldPointer(fileData.?, "MINLEN").*, Inheritance.fieldPointer(fileData.?, "MAXLEN").* })) {
                    return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N71872: { Inheritance.clinit(Boolean); break :jclinit_N71872 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
                } else {
                    const pathData: ?*AbPathData = Inheritance.upcast(?*AbPathData, AbPathData.getInstance());
                    const extension: ?*String = Inheritance.upcast(?*String, Inheritance.call(pathData.?, "getExtension", .{ fileName }));
                    const uploadMedia: ?*UploadMediaSingleton = Inheritance.upcast(?*UploadMediaSingleton, UploadMediaSingleton.getInstance());
                    if (!Inheritance.call(uploadMedia.?, "isWriterSupported", .{ extension }) and !Inheritance.call(uploadMedia.?, "isReaderSupported", .{ extension })) {
                        return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N71842: { Inheritance.clinit(Boolean); break :jclinit_N71842 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
                    }
                }
            } else {
                if (Inheritance.call((jclinit_N71208: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71208 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    const stringBuffer: ?*StringMaker = StringMaker.create();
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("File Size To Large: ") });
                    _ = Inheritance.call(stringBuffer.?, "appendlong", .{ size });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(">") });
                    _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(fileData.?, "MAXIMAGEFILESIZE").*) });
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
                }
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N71497: { Inheritance.clinit(Boolean); break :jclinit_N71497 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            _ = Inheritance.receiver(self, "processImageFiles").processImageFiles();
        } else {
            if (Inheritance.call((jclinit_N70848: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70848 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                const stringBuffer: ?*StringMaker = StringMaker.create();
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("File Size To Small: ") });
                _ = Inheritance.call(stringBuffer.?, "appendlong", .{ size });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(">") });
                _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(fileData.?, "MINIMAGEFILESIZE").*) });
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
            }
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N71137: { Inheritance.clinit(Boolean); break :jclinit_N71137 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
        }
        return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N71916: { Inheritance.clinit(Boolean); break :jclinit_N71916 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
    }
    

    pub fn validationInfo4(self: *Self, stringBuffer: ?*StringMaker, fileName: ?*String, fileItemFieldName: ?*String, size: i64) void {
        const fileData: ?*FileData = Inheritance.upcast(?*FileData, FileData.getInstance());
        if (Inheritance.arithmetic(.greater, size, Inheritance.fieldPointer(fileData.?, "MINIMAGEFILESIZE").*)) {
            if (Inheritance.call(fileItemFieldName.?, "compareTo", .{ Inheritance.fieldPointer(self.basicItemData.?, "IMAGE").* }) == 0) {
                if (Inheritance.arithmetic(.less, size, Inheritance.fieldPointer(fileData.?, "MAXIMAGEFILESIZE").*)) {
                    if (!Inheritance.call(StringValidationUtil.getInstance().?, "isValidRequired", .{ fileName, Inheritance.fieldPointer(fileData.?, "MINLEN").*, Inheritance.fieldPointer(fileData.?, "MAXLEN").* })) {
                        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("FileName must be >") });
                        _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(fileData.?, "MINLEN").*) });
                        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" and <") });
                        _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(fileData.?, "MAXLEN").*) });
                        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br/>") });
                    } else {
                        const pathData: ?*AbPathData = Inheritance.upcast(?*AbPathData, AbPathData.getInstance());
                        const extension: ?*String = Inheritance.upcast(?*String, Inheritance.call(pathData.?, "getExtension", .{ fileName }));
                        const uploadMedia: ?*UploadMediaSingleton = Inheritance.upcast(?*UploadMediaSingleton, UploadMediaSingleton.getInstance());
                        if (!Inheritance.call(uploadMedia.?, "isWriterSupported", .{ extension }) and !Inheritance.call(uploadMedia.?, "isReaderSupported", .{ extension })) {
                            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Image type: ") });
                            _ = Inheritance.call(stringBuffer.?, "append", .{ extension });
                            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" not supported.<br />") });
                        }
                    }
                } else {
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Image File Is To Large. ") });
                    _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(fileData.?, "MINIMAGEFILESIZE").*) });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" < > ") });
                    _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(fileData.?, "MAXIMAGEFILESIZE").*) });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br/>") });
                }
            }
        } else {
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Image File Is To Small. ") });
            _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(fileData.?, "MINIMAGEFILESIZE").*) });
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" < > ") });
            _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(fileData.?, "MAXIMAGEFILESIZE").*) });
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br/>") });
        }
    }
    

    // throws Exception
    pub fn getTransformInfoInterface(self: *Self) ?*TransformInfoInterface {
        return Inheritance.upcast(?*TransformInfoInterface, Inheritance.receiver(&self.base, "getTransformInfoInterface").getTransformInfoInterface());
    }
};

