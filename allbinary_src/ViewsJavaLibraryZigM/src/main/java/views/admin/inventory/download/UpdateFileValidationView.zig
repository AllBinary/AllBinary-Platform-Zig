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
// package views.admin.inventory.download

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const StoreFrontFactory = @import("org/allbinary/business/context/modules/storefront/StoreFrontFactory.zig").StoreFrontFactory;
const StoreFrontInterface = @import("org/allbinary/business/context/modules/storefront/StoreFrontInterface.zig").StoreFrontInterface;
const BasicItemData = @import("org/allbinary/business/user/commerce/inventory/item/BasicItemData.zig").BasicItemData;
const BasicItemValidation = @import("org/allbinary/business/user/commerce/inventory/item/BasicItemValidation.zig").BasicItemValidation;
const DownloadItemData = @import("org/allbinary/business/user/commerce/inventory/item/download/DownloadItemData.zig").DownloadItemData;
const DownloadableItem = @import("org/allbinary/business/user/commerce/inventory/item/download/DownloadableItem.zig").DownloadableItem;
const DownloadableItemValidation = @import("org/allbinary/business/user/commerce/inventory/item/download/DownloadableItemValidation.zig").DownloadableItemValidation;
const MoneyException = @import("org/allbinary/business/user/commerce/money/MoneyException.zig").MoneyException;
const InventoryEntity = @import("org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntity.zig").InventoryEntity;
const InventoryEntityFactory = @import("org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.zig").InventoryEntityFactory;
const GLOBALS2 = @import("org/allbinary/globals/GLOBALS2.zig").GLOBALS2;
const URLGLOBALS = @import("org/allbinary/globals/URLGLOBALS.zig").URLGLOBALS;
const HttpFileUploadUtil = @import("org/allbinary/logic/communication/http/file/upload/HttpFileUploadUtil.zig").HttpFileUploadUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ValidationComponentInterface = @import("org/allbinary/logic/control/validate/ValidationComponentInterface.zig").ValidationComponentInterface;
const AbFile = @import("org/allbinary/logic/io/file/AbFile.zig").AbFile;
const FileData = @import("org/allbinary/logic/io/file/FileData.zig").FileData;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const FileItem = @import("org/apache/commons/fileupload/FileItem.zig").FileItem;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const DownloadableInventoryItemView = @import("views/admin/inventory/download/DownloadableInventoryItemView.zig").DownloadableInventoryItemView;
const Long = @import("java/lang/Long.zig").Long;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const UpdateFileValidationView = struct {
    const Self = @This();
    pub const java_name = "views.admin.inventory.download.UpdateFileValidationView";
    base: DownloadableInventoryItemView = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    // Implements ValidationComponentInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
    }
    

    pub fn create1(transformInfoInterface: ?*TransformInfoInterface) *Self {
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
            const command: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap().?, "get", .{ (jclinit_N66864: { Inheritance.clinit(GLOBALS2); break :jclinit_N66864 Inheritance.Declaring(GLOBALS2, "ADMINCOMMAND").ADMINCOMMAND; }) })));
            if (Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ command }) or Inheritance.call(command.?, "compareTo", .{ Inheritance.fieldPointer(self.commonStrings.?, "UPDATE").* }) != 0) {
                if (Inheritance.call((jclinit_N67012: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67012 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Invalid AdminCommand="), command), self, Inheritance.fieldPointer(self.commonStrings.?, "IS_VALID").* });
                }
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67132: { Inheritance.clinit(Boolean); break :jclinit_N67132 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            { // try
                const inventoryEntity: ?*InventoryEntity = Inheritance.upcast(?*InventoryEntity, Inheritance.receiverOf(InventoryEntityFactory.getInstance().?, "getInventoryEntityInstance").getInventoryEntityInstance());
                Inheritance.fieldPointer(self, "itemInterface").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "itemInterface").*), Inheritance.call(inventoryEntity.?, "getItem", .{ Inheritance.fieldPointer(self, "id").* }));
            }
            // catch (MoneyException e):
//                 if (Inheritance.call((jclinit_N67283: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67283 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
//                     _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Existing Item With MoneyException"), self, Inheritance.fieldPointer(self.commonStrings.?, "IS_VALID").*, e });
//                 }
            if (Object.isNull(Inheritance.fieldPointer(self, "itemInterface").*)) {
                if (Inheritance.call((jclinit_N67454: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67454 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Item Does Not Exist"), self, Inheritance.fieldPointer(self.commonStrings.?, "IS_VALID").* });
                }
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67561: { Inheritance.clinit(Boolean); break :jclinit_N67561 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.same(Inheritance.receiver(Inheritance.callStatic(BasicItemValidation, "create1", .{ Inheritance.fieldPointer(self, "itemInterface").* }), "isValid").isValid(), (jclinit_N67622: { Inheritance.clinit(Boolean); break :jclinit_N67622 Inheritance.Declaring(Boolean, "FALSE").FALSE; }))) {
                if (Inheritance.call((jclinit_N67654: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67654 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("BasicItem is not valid"), self, Inheritance.fieldPointer(self.commonStrings.?, "IS_VALID").* });
                }
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67761: { Inheritance.clinit(Boolean); break :jclinit_N67761 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            const storeFrontInterface: ?*StoreFrontInterface = Inheritance.upcast(?*StoreFrontInterface, Inheritance.callStatic(StoreFrontFactory, "getInstance", .{ Inheritance.receiverOf(Inheritance.receiver(self, "getWeblisketSession").getWeblisketSession().?, "getStoreName").getStoreName() }));
            const fullCategory: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ URLGLOBALS.getWebappPath() }).?, "append", .{ Inheritance.receiver(storeFrontInterface.?, "getCurrentHostNamePath").getCurrentHostNamePath() }).?, "append", .{ Inheritance.receiverOf(Inheritance.fieldPointer(self, "itemInterface").*.?, "getCategory").getCategory() }))));
            const categoryFile: ?*AbFile = Inheritance.upcast(?*AbFile, Inheritance.callStatic(AbFile, "createAbFile", .{ fullCategory }));
            if (!categoryFile.?.isDirectory()) {
                if (Inheritance.call((jclinit_N68078: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68078 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Category Does Not Exist: "), fullCategory), self, Inheritance.fieldPointer(self.commonStrings.?, "IS_VALID").* });
                }
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68198: { Inheritance.clinit(Boolean); break :jclinit_N68198 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            const downloadableFileObject: ?Object = Inheritance.upcast(?Object, Inheritance.call(Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap().?, "get", .{ (jclinit_N68249: { Inheritance.clinit(DownloadItemData); break :jclinit_N68249 Inheritance.Declaring(DownloadItemData, "FILE").FILE; }) }));
            if (Inheritance.call(HttpFileUploadUtil.getInstance().?, "isValid", .{ downloadableFileObject })) {
                const fileItem: ?*FileItem = Inheritance.upcast(?*FileItem, Inheritance.cast(?*FileItem, downloadableFileObject));
                const fileName: ?*String = Inheritance.upcast(?*String, fileItem.?.getName());
                const size: i64 = fileItem.?.getSize();
                _ = Inheritance.callStatic(HttpFileUploadUtil, "log", .{ fileItem });
                if (Object.same(Inheritance.call(self, "isValid", .{ fileName, size }), (jclinit_N68572: { Inheritance.clinit(Boolean); break :jclinit_N68572 Inheritance.Declaring(Boolean, "FALSE").FALSE; }))) {
                    return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68703: { Inheritance.clinit(Boolean); break :jclinit_N68703 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
                } else {
                    _ = Inheritance.call(self, "processFile", .{ fileItem });
                    _ = Inheritance.call(Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap().?, "put", .{ (jclinit_N68647: { Inheritance.clinit(DownloadItemData); break :jclinit_N68647 Inheritance.Declaring(DownloadItemData, "SIZE").SIZE; }), String.valueOf(size) });
                }
            } else {
                _ = Inheritance.call(Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap().?, "remove", .{ (jclinit_N68349: { Inheritance.clinit(DownloadItemData); break :jclinit_N68349 Inheritance.Declaring(DownloadItemData, "FILE").FILE; }) });
            }
            const licenseFileObject: ?Object = Inheritance.upcast(?Object, Inheritance.call(Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap().?, "get", .{ (jclinit_N68757: { Inheritance.clinit(DownloadItemData); break :jclinit_N68757 Inheritance.Declaring(DownloadItemData, "LICENSE_FILE").LICENSE_FILE; }) }));
            if (Inheritance.call(HttpFileUploadUtil.getInstance().?, "isValid", .{ licenseFileObject })) {
                const fileItem: ?*FileItem = Inheritance.upcast(?*FileItem, Inheritance.cast(?*FileItem, licenseFileObject));
                const fileName: ?*String = Inheritance.upcast(?*String, fileItem.?.getName());
                const size: i64 = fileItem.?.getSize();
                _ = Inheritance.callStatic(HttpFileUploadUtil, "log", .{ fileItem });
                if (Object.same(Inheritance.call(self, "isValid", .{ fileName, size }), (jclinit_N69080: { Inheritance.clinit(Boolean); break :jclinit_N69080 Inheritance.Declaring(Boolean, "FALSE").FALSE; }))) {
                } else {
                    _ = Inheritance.call(self, "processFile", .{ fileItem });
                }
            } else {
                _ = Inheritance.call(Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap().?, "remove", .{ (jclinit_N68857: { Inheritance.clinit(DownloadItemData); break :jclinit_N68857 Inheritance.Declaring(DownloadItemData, "LICENSE_FILE").LICENSE_FILE; }) });
            }
            const extraFilesObject: ?Object = Inheritance.upcast(?Object, Inheritance.call(Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap().?, "get", .{ (jclinit_N69168: { Inheritance.clinit(DownloadItemData); break :jclinit_N69168 Inheritance.Declaring(DownloadItemData, "EXTRA_FILES").EXTRA_FILES; }) }));
            if (Inheritance.call(HttpFileUploadUtil.getInstance().?, "isValid", .{ extraFilesObject })) {
                const fileItem: ?*FileItem = Inheritance.upcast(?*FileItem, Inheritance.cast(?*FileItem, extraFilesObject));
                const fileName: ?*String = Inheritance.upcast(?*String, fileItem.?.getName());
                const size: i64 = fileItem.?.getSize();
                _ = Inheritance.callStatic(HttpFileUploadUtil, "log", .{ fileItem });
                if (Object.same(Inheritance.call(self, "isValid", .{ fileName, size }), (jclinit_N69491: { Inheritance.clinit(Boolean); break :jclinit_N69491 Inheritance.Declaring(Boolean, "FALSE").FALSE; }))) {
                } else {
                    _ = Inheritance.call(self, "processFile", .{ fileItem });
                    _ = Inheritance.call(self, "unzip", .{ fileItem });
                }
            } else {
                _ = Inheritance.call(Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap().?, "remove", .{ (jclinit_N69268: { Inheritance.clinit(DownloadItemData); break :jclinit_N69268 Inheritance.Declaring(DownloadItemData, "EXTRA_FILES").EXTRA_FILES; }) });
            }
            const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap());
            _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "basicItemData").*.?, "ID").*, Inheritance.receiverOf(Inheritance.fieldPointer(self, "itemInterface").*.?, "getId").getId() });
            const licenseObject: ?Object = Inheritance.upcast(?Object, Inheritance.call(hashMap.?, "get", .{ (jclinit_N69698: { Inheritance.clinit(DownloadItemData); break :jclinit_N69698 Inheritance.Declaring(DownloadItemData, "LICENSE_FILE").LICENSE_FILE; }) }));
            if (!Object.isNull(licenseObject)) {
                _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N69846: { Inheritance.clinit(DownloadItemData); break :jclinit_N69846 Inheritance.Declaring(DownloadItemData, "LICENSE_FILE").LICENSE_FILE; }), Inheritance.receiverOf((Inheritance.cast(?*FileItem, licenseObject)).?, "getName").getName() });
            } else {
                _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N69776: { Inheritance.clinit(DownloadItemData); break :jclinit_N69776 Inheritance.Declaring(DownloadItemData, "LICENSE_FILE").LICENSE_FILE; }), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
            }
            const fileObject: ?Object = Inheritance.upcast(?Object, Inheritance.call(hashMap.?, "get", .{ (jclinit_N69928: { Inheritance.clinit(DownloadItemData); break :jclinit_N69928 Inheritance.Declaring(DownloadItemData, "FILE").FILE; }) }));
            if (!Object.isNull(fileObject)) {
                _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N70076: { Inheritance.clinit(DownloadItemData); break :jclinit_N70076 Inheritance.Declaring(DownloadItemData, "FILE").FILE; }), Inheritance.receiverOf((Inheritance.cast(?*FileItem, fileObject)).?, "getName").getName() });
            } else {
                _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N70006: { Inheritance.clinit(DownloadItemData); break :jclinit_N70006 Inheritance.Declaring(DownloadItemData, "FILE").FILE; }), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
            }
            Inheritance.fieldPointer(self, "downloadableItem").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "downloadableItem").*), Inheritance.callStatic(DownloadableItem, "create1", .{ hashMap }));
            const downloadableItemValidation: ?*DownloadableItemValidation = Inheritance.callStatic(DownloadableItemValidation, "create1", .{ Inheritance.fieldPointer(self, "downloadableItem").* });
            if (Object.same(Inheritance.receiver(downloadableItemValidation.?, "isValid").isValid(), (jclinit_N70249: { Inheritance.clinit(Boolean); break :jclinit_N70249 Inheritance.Declaring(Boolean, "FALSE").FALSE; }))) {
                if (Inheritance.call((jclinit_N70281: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70281 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("DownloadableItem is not valid"), self, Inheritance.fieldPointer(self.commonStrings.?, "IS_VALID").* });
                }
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N70388: { Inheritance.clinit(Boolean); break :jclinit_N70388 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N70411: { Inheritance.clinit(Boolean); break :jclinit_N70411 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N70450: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70450 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Exception in validation"), self, Inheritance.fieldPointer(self.commonStrings.?, "IS_VALID").*, e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N70565: { Inheritance.clinit(Boolean); break :jclinit_N70565 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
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
            const command: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap().?, "get", .{ (jclinit_N70809: { Inheritance.clinit(GLOBALS2); break :jclinit_N70809 Inheritance.Declaring(GLOBALS2, "ADMINCOMMAND").ADMINCOMMAND; }) })));
            if (Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ command }) or Inheritance.call(command.?, "compareTo", .{ Inheritance.fieldPointer(self.commonStrings.?, "UPDATE").* }) != 0) {
                return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*));
            }
            if (Object.isNull(Inheritance.fieldPointer(self, "itemInterface").*)) {
                const ITEM_NOT_FOUND: ?*String = String.literal("Item Does Not Exist");
                if (Inheritance.call((jclinit_N71057: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71057 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ ITEM_NOT_FOUND, self, String.literal("validationInfo()") });
                }
                return Inheritance.upcast(?*String, ITEM_NOT_FOUND);
            }
            const basicItemValidation: ?*BasicItemValidation = Inheritance.callStatic(BasicItemValidation, "create1", .{ Inheritance.fieldPointer(self, "itemInterface").* });
            if (Object.same(Inheritance.receiver(basicItemValidation.?, "isValid").isValid(), (jclinit_N71241: { Inheritance.clinit(Boolean); break :jclinit_N71241 Inheritance.Declaring(Boolean, "FALSE").FALSE; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.receiver(basicItemValidation.?, "validationInfo").validationInfo() });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br/>") });
            }
            const storeFrontInterface: ?*StoreFrontInterface = Inheritance.upcast(?*StoreFrontInterface, Inheritance.callStatic(StoreFrontFactory, "getInstance", .{ Inheritance.receiverOf(Inheritance.receiver(self, "getWeblisketSession").getWeblisketSession().?, "getStoreName").getStoreName() }));
            const fullCategory: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ URLGLOBALS.getWebappPath() }).?, "append", .{ Inheritance.receiver(storeFrontInterface.?, "getCurrentHostNamePath").getCurrentHostNamePath() }).?, "append", .{ Inheritance.receiverOf(Inheritance.fieldPointer(self, "itemInterface").*.?, "getCategory").getCategory() }))));
            if (Inheritance.call((jclinit_N71538: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71538 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Category: "), fullCategory), self, String.literal("validationInfo()") });
            }
            const categoryFile: ?*AbFile = Inheritance.upcast(?*AbFile, Inheritance.callStatic(AbFile, "createAbFile", .{ fullCategory }));
            if (!categoryFile.?.isDirectory()) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Category ") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.receiverOf(Inheritance.fieldPointer(self, "itemInterface").*.?, "getCategory").getCategory() });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" does not exist.") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br />") });
            }
            const downloadableFileObject: ?Object = Inheritance.upcast(?Object, Inheritance.call(Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap().?, "get", .{ (jclinit_N71880: { Inheritance.clinit(DownloadItemData); break :jclinit_N71880 Inheritance.Declaring(DownloadItemData, "FILE").FILE; }) }));
            if (Inheritance.call(HttpFileUploadUtil.getInstance().?, "isValid", .{ downloadableFileObject })) {
                const fileItem: ?*FileItem = Inheritance.upcast(?*FileItem, Inheritance.cast(?*FileItem, downloadableFileObject));
                const fileName: ?*String = Inheritance.upcast(?*String, fileItem.?.getName());
                const size: i64 = fileItem.?.getSize();
                _ = Inheritance.call(self, "validationInfo", .{ stringBuffer, fileName, size });
            } else {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Download File Missing") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br/>") });
            }
            const licenseFileObject: ?Object = Inheritance.upcast(?Object, Inheritance.call(Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap().?, "get", .{ (jclinit_N72223: { Inheritance.clinit(DownloadItemData); break :jclinit_N72223 Inheritance.Declaring(DownloadItemData, "LICENSE_FILE").LICENSE_FILE; }) }));
            if (Inheritance.call(HttpFileUploadUtil.getInstance().?, "isValid", .{ licenseFileObject })) {
                const fileItem: ?*FileItem = Inheritance.upcast(?*FileItem, Inheritance.cast(?*FileItem, licenseFileObject));
                const fileName: ?*String = Inheritance.upcast(?*String, fileItem.?.getName());
                const size: i64 = fileItem.?.getSize();
                _ = Inheritance.call(self, "validationInfo", .{ stringBuffer, fileName, size });
            } else {
            }
            const extraFilesObject: ?Object = Inheritance.upcast(?Object, Inheritance.call(Inheritance.receiver(self, "getRequestHashMap").getRequestHashMap().?, "get", .{ (jclinit_N72508: { Inheritance.clinit(DownloadItemData); break :jclinit_N72508 Inheritance.Declaring(DownloadItemData, "EXTRA_FILES").EXTRA_FILES; }) }));
            if (Inheritance.call(HttpFileUploadUtil.getInstance().?, "isValid", .{ extraFilesObject })) {
                const fileItem: ?*FileItem = Inheritance.upcast(?*FileItem, Inheritance.cast(?*FileItem, extraFilesObject));
                const fileName: ?*String = Inheritance.upcast(?*String, fileItem.?.getName());
                const size: i64 = fileItem.?.getSize();
                _ = Inheritance.call(self, "validationInfo", .{ stringBuffer, fileName, size });
            } else {
            }
            if (!Object.isNull(Inheritance.fieldPointer(self, "downloadableItem").*)) {
                const downloadableItemValidation: ?*DownloadableItemValidation = Inheritance.callStatic(DownloadableItemValidation, "create1", .{ Inheritance.fieldPointer(self, "downloadableItem").* });
                if (Object.same(Inheritance.receiver(downloadableItemValidation.?, "isValid").isValid(), (jclinit_N72865: { Inheritance.clinit(Boolean); break :jclinit_N72865 Inheritance.Declaring(Boolean, "FALSE").FALSE; }))) {
                    const log: ?*String = Inheritance.upcast(?*String, Inheritance.receiver(downloadableItemValidation.?, "validationInfo").validationInfo());
                    if (Inheritance.call((jclinit_N72947: { Inheritance.clinit(LogConfigTypes); break :jclinit_N72947 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ log, self, Inheritance.fieldPointer(self.commonStrings.?, "IS_VALID").* });
                    }
                    _ = Inheritance.call(stringBuffer.?, "append", .{ log });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br/>") });
                }
            }
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N73161: { Inheritance.clinit(LogConfigTypes); break :jclinit_N73161 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to generate validation error info"), self, String.literal("validationInfo()"), e });
//             }
//             return String.literal("Error Getting Validation Info");
    }
    

    // throws Exception
    pub fn isValid2(self: *Self, fileName: ?*String, size: i64) ?*Boolean {
        const fileData: ?*FileData = Inheritance.upcast(?*FileData, FileData.getInstance());
        if (Inheritance.arithmetic(.greater, size, Inheritance.fieldPointer(fileData.?, "MINDOWNLOADABLEFILESIZE").*)) {
            if (Inheritance.arithmetic(.less, size, Inheritance.fieldPointer(fileData.?, "MAXDOWNLOADABLEFILESIZE").*)) {
                if (!Inheritance.call(StringValidationUtil.getInstance().?, "isValidRequired", .{ fileName, Inheritance.fieldPointer(fileData.?, "MINLEN").*, Inheritance.fieldPointer(fileData.?, "MAXLEN").* })) {
                    if (Inheritance.call((jclinit_N74160: { Inheritance.clinit(LogConfigTypes); break :jclinit_N74160 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                        const stringBuffer: ?*StringMaker = StringMaker.create();
                        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("File name is not valid: ") });
                        _ = Inheritance.call(stringBuffer.?, "append", .{ fileName });
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, Inheritance.fieldPointer(self.commonStrings.?, "IS_VALID").* });
                    }
                    return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N74376: { Inheritance.clinit(Boolean); break :jclinit_N74376 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
                } else {
                }
            } else {
                if (Inheritance.call((jclinit_N73761: { Inheritance.clinit(LogConfigTypes); break :jclinit_N73761 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    const stringBuffer: ?*StringMaker = StringMaker.create();
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("File Size To Large: ") });
                    _ = Inheritance.call(stringBuffer.?, "appendlong", .{ size });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(">") });
                    _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(fileData.?, "MAXDOWNLOADABLEFILESIZE").*) });
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, Inheritance.fieldPointer(self.commonStrings.?, "IS_VALID").* });
                }
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N74043: { Inheritance.clinit(Boolean); break :jclinit_N74043 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
        } else {
            if (Inheritance.call((jclinit_N73408: { Inheritance.clinit(LogConfigTypes); break :jclinit_N73408 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                const stringBuffer: ?*StringMaker = StringMaker.create();
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("File Size To Small: ") });
                _ = Inheritance.call(stringBuffer.?, "appendlong", .{ size });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(">") });
                _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(fileData.?, "MINDOWNLOADABLEFILESIZE").*) });
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, Inheritance.fieldPointer(self.commonStrings.?, "IS_VALID").* });
            }
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N73690: { Inheritance.clinit(Boolean); break :jclinit_N73690 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
        }
        return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N74405: { Inheritance.clinit(Boolean); break :jclinit_N74405 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
    }
    

    pub fn validationInfo3(self: *Self, stringBuffer: ?*StringMaker, fileName: ?*String, size: i64) void {
        _ = &self;
        const fileData: ?*FileData = Inheritance.upcast(?*FileData, FileData.getInstance());
        if (Inheritance.arithmetic(.greater, size, Inheritance.fieldPointer(fileData.?, "MINDOWNLOADABLEFILESIZE").*)) {
            if (Inheritance.arithmetic(.less, size, Inheritance.fieldPointer(fileData.?, "MAXDOWNLOADABLEFILESIZE").*)) {
                if (!Inheritance.call(StringValidationUtil.getInstance().?, "isValidRequired", .{ fileName, Inheritance.fieldPointer(fileData.?, "MINLEN").*, Inheritance.fieldPointer(fileData.?, "MAXLEN").* })) {
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("File Name must be more than ") });
                    _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(fileData.?, "MINLEN").*) });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" and less than ") });
                    _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(fileData.?, "MAXLEN").*) });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" characters in length: ") });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ fileName });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br/>") });
                } else {
                }
            } else {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("File Is Not The Right Size. ") });
                _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(fileData.?, "MINDOWNLOADABLEFILESIZE").*) });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("< >") });
                _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(fileData.?, "MAXDOWNLOADABLEFILESIZE").*) });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br/>") });
            }
        }
    }
    

    // throws Exception
    pub fn getTransformInfoInterface(self: *Self) ?*TransformInfoInterface {
        return Inheritance.upcast(?*TransformInfoInterface, Inheritance.receiver(&self.base, "getTransformInfoInterface").getTransformInfoInterface());
    }
};

