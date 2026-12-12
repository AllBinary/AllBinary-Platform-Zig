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
// package org.allbinary.game.score

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ByteArrayInputStream = @import("java/io/ByteArrayInputStream.zig").ByteArrayInputStream;
const DataInputStream = @import("java/io/DataInputStream.zig").DataInputStream;
// const EOFException = @import("java/io/EOFException.zig").EOFException;
const IOException = @import("java/io/IOException.zig").IOException;
const RecordComparator = @import("javax/microedition/rms/RecordComparator.zig").RecordComparator;
const RecordEnumeration = @import("javax/microedition/rms/RecordEnumeration.zig").RecordEnumeration;
const RecordStore = @import("javax/microedition/rms/RecordStore.zig").RecordStore;
const RecordStoreException = @import("javax/microedition/rms/RecordStoreException.zig").RecordStoreException;
const RecordStoreNotFoundException = @import("javax/microedition/rms/RecordStoreNotFoundException.zig").RecordStoreNotFoundException;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const GameInfo = @import("org/allbinary/game/GameInfo.zig").GameInfo;
const NullRecordComparator = @import("org/allbinary/game/configuration/persistance/NullRecordComparator.zig").NullRecordComparator;
const NullRecordFilter = @import("org/allbinary/game/configuration/persistance/NullRecordFilter.zig").NullRecordFilter;
const NullRecordStore = @import("org/allbinary/game/configuration/persistance/NullRecordStore.zig").NullRecordStore;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const PreLogUtil = @import("org/allbinary/logic/communication/log/PreLogUtil.zig").PreLogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const PlatformRecordIdUtil = @import("org/allbinary/persistance/PlatformRecordIdUtil.zig").PlatformRecordIdUtil;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const HighScore = @import("org/allbinary/game/score/HighScore.zig").HighScore;
const HighScores = @import("org/allbinary/game/score/HighScores.zig").HighScores;
const ScoreComparator = @import("org/allbinary/game/score/ScoreComparator.zig").ScoreComparator;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const RecordStoreHighScores = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.score.RecordStoreHighScores";
    base: HighScores = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    platformRecordIdUtil: ?*PlatformRecordIdUtil = null,
    tsUtil: ?*TsUtil = null,
    RECORD_ID: ?*String = null,
    MAXHIGHSCORES: i32 = 0,
    gameInfo: ?*GameInfo = null,
    abeClientInformation: ?*AbeClientInformationInterface = null,
    recordComparatorInterface: ?*RecordComparator = null,
    var hashTable: ?*ABHashtable = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        hashTable = Inheritance.upcast(?*ABHashtable, Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        Inheritance.clinit(HighScores);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.platformRecordIdUtil = Inheritance.upcast(?*PlatformRecordIdUtil, PlatformRecordIdUtil.getInstance());
        this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
        this.RECORD_ID = String.literal("_HS");
        this.MAXHIGHSCORES = 100;
        
        
        
    }
    

    pub fn create6(abeClientInformation: ?*AbeClientInformationInterface, gameInfo: ?*GameInfo, name: ?*String, heading: ?*String, columnTwoHeading: ?*String, recordComparatorInterface: ?*RecordComparator) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit6(abeClientInformation, gameInfo, name, heading, columnTwoHeading, recordComparatorInterface);
        return this;
    }

    pub fn jinit6(this: *Self, abeClientInformation: ?*AbeClientInformationInterface, gameInfo: ?*GameInfo, name: ?*String, heading: ?*String, columnTwoHeading: ?*String, recordComparatorInterface: ?*RecordComparator) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ name, heading, columnTwoHeading });
        this.initFields();
        this.abeClientInformation = abeClientInformation;
        this.gameInfo = gameInfo;
        this.recordComparatorInterface = recordComparatorInterface;
        _ = Inheritance.call(this, "load", .{  });
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance(abeClientInformation: ?*AbeClientInformationInterface, gameInfo: ?*GameInfo, highScoreName: ?*String, heading: ?*String, columnTwoHeading: ?*String, recordComparatorInterface: ?*RecordComparator) ?*HighScores {
        Self.jclinit();
        // Java synchronized method
        const javaMonitor = Object.classMonitor(Self).enter();
        defer javaMonitor.exit();
        const highScoresCanBeNull: ?Object = Inheritance.upcast(?Object, Inheritance.call(RecordStoreHighScores.hashTable.?, "get", .{ Inheritance.cast(?Object, highScoreName) }));
        if (Object.isNull(highScoresCanBeNull)) {
            const highScores: ?*HighScores = Inheritance.upcast(?*HighScores, Inheritance.callStatic(RecordStoreHighScores, "create6", .{ abeClientInformation, gameInfo, highScoreName, heading, columnTwoHeading, recordComparatorInterface }));
            _ = Inheritance.call(RecordStoreHighScores.hashTable.?, "put", .{ Inheritance.call(highScores.?, "getName", .{  }), highScores });
            return Inheritance.upcast(?*HighScores, highScores);
        }
        return Inheritance.upcast(?*HighScores, Inheritance.upcast(?*HighScores, Inheritance.cast(?*HighScores, highScoresCanBeNull)));
    }
    

    pub fn getRecordId(self: *Self, abeClientInformation: ?*AbeClientInformationInterface) ?*String {
        return Inheritance.upcast(?*String, Inheritance.call(self.platformRecordIdUtil.?, "getRecordId", .{ abeClientInformation, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "UNDERSCORE").* }).?, "append", .{ Inheritance.call(self, "getName", .{  }) }).?, "append", .{ self.RECORD_ID }))) }));
    }
    

    pub fn addHighScore(self: *Self, newHighScore: ?*HighScore) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        var recordStore: ?*RecordStore = Inheritance.upcast(?*RecordStore, (jclinit_N67725: { Inheritance.clinit(NullRecordStore); break :jclinit_N67725 Inheritance.Declaring(NullRecordStore, "NULL_RECORD_STORE").NULL_RECORD_STORE; }));
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Adding HighScore: ") }).?, "appendlong", .{ Inheritance.number(i64, Inheritance.call(newHighScore.?, "getScore", .{  })) }))), self, Inheritance.fieldPointer(self.commonStrings.?, "ADD").* });
            if (Inheritance.call(self, "isTooManyHighScores", .{  })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Removing Lowest Score"), self, Inheritance.fieldPointer(self.commonStrings.?, "ADD").* });
                _ = Inheritance.call(self, "removeLowestHighScore", .{  });
            }
            recordStore = Inheritance.upcast(@TypeOf(recordStore), Inheritance.callStatic(RecordStore, "openRecordStore", .{ Inheritance.call(self, "getRecordId", .{ self.abeClientInformation }), true }));
            const highScoreBytes: []i8 = Inheritance.call(newHighScore.?, "getAsBytes", .{  });
            const recordId: i32 = Inheritance.call(recordStore.?, "addRecord", .{ highScoreBytes, 0, @as(i32, @intCast(highScoreBytes.len)) }); _ = recordId;
            _ = Inheritance.call(self, "load", .{  });
        }
        // catch (RecordStoreException e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "ADD").*, e });
        // catch (IOException e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "ADD").*, e });
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "ADD").*, e });
        { // finally
            { // try
                if (!Object.isNull(recordStore)) {
                    _ = Inheritance.callStatic(PreLogUtil, "put", .{ String.literal("Closing RecordStore"), self, Inheritance.fieldPointer(self.commonStrings.?, "ADD").* });
                    _ = Inheritance.call(recordStore.?, "closeRecordStore", .{  });
                }
            }
            // catch (RecordStoreException e):
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "ADD").*, e });
        }
    }
    

    pub fn removeLowestHighScore(self: *Self) void {
        var recordStore: ?*RecordStore = Inheritance.upcast(?*RecordStore, (jclinit_N68807: { Inheritance.clinit(NullRecordStore); break :jclinit_N68807 Inheritance.Declaring(NullRecordStore, "NULL_RECORD_STORE").NULL_RECORD_STORE; }));
        { // try
            recordStore = Inheritance.upcast(@TypeOf(recordStore), Inheritance.callStatic(RecordStore, "openRecordStore", .{ Inheritance.call(self, "getRecordId", .{ self.abeClientInformation }), true }));
            const recordEnum: ?*RecordEnumeration = Inheritance.upcast(?*RecordEnumeration, Inheritance.call(recordStore.?, "enumerateRecords", .{ (jclinit_N69137: { Inheritance.clinit(NullRecordFilter); break :jclinit_N69137 Inheritance.Declaring(NullRecordFilter, "NULL_RECORD_FILTER").NULL_RECORD_FILTER; }), (jclinit_N69153: { Inheritance.clinit(NullRecordComparator); break :jclinit_N69153 Inheritance.Declaring(NullRecordComparator, "NULL_RECORD_COMPARATOR").NULL_RECORD_COMPARATOR; }), true }));
            const scoreComparator: ?*ScoreComparator = Inheritance.upcast(?*ScoreComparator, (Inheritance.cast(?*ScoreComparator, self.recordComparatorInterface)));
            var bestHighScore: ?*HighScore = Inheritance.callStatic(HighScore, "create4", .{ -1, String.literal("none"), (jclinit_N69289: { Inheritance.clinit(GameInfo); break :jclinit_N69289 Inheritance.Declaring(GameInfo, "NONE").NONE; }), Inheritance.call(scoreComparator.?, "getBestScore", .{  }) });
            var recordAsBytes: []i8 = &.{};
            var byteArrayInputStream: ?*ByteArrayInputStream = null;
            var inputStream: ?*DataInputStream = null;
            while (Inheritance.call(recordEnum.?, "hasNextElement", .{  })) {
                const id: i32 = Inheritance.call(recordEnum.?, "nextRecordId", .{  });
                recordAsBytes = Inheritance.upcast(@TypeOf(recordAsBytes), Inheritance.call(self.tsUtil.?, "getRecord", .{ recordStore, id }));
                if (!Object.isNull(recordAsBytes)) {
                    byteArrayInputStream = Inheritance.callStatic(ByteArrayInputStream, "create1", .{ recordAsBytes });
                    inputStream = Inheritance.callStatic(DataInputStream, "create1", .{ byteArrayInputStream });
                    const name: ?*String = Inheritance.upcast(?*String, Inheritance.call(inputStream.?, "readUTF", .{  }));
                    const nextScore: i64 = Inheritance.call(inputStream.?, "readLong", .{  });
                    const nextCurrentHighScore: ?*HighScore = Inheritance.callStatic(HighScore, "create4", .{ id, name, (jclinit_N69777: { Inheritance.clinit(GameInfo); break :jclinit_N69777 Inheritance.Declaring(GameInfo, "NONE").NONE; }), nextScore });
                    if (Object.same(Inheritance.call(self.recordComparatorInterface.?, "compare", .{ Inheritance.call(nextCurrentHighScore.?, "getAsBytes", .{  }), Inheritance.call(bestHighScore.?, "getAsBytes", .{  }) }), (jclinit_N69880: { Inheritance.clinit(RecordComparator); break :jclinit_N69880 Inheritance.Declaring(RecordComparator, "FOLLOWS").FOLLOWS; }))) {
                        bestHighScore = nextCurrentHighScore;
                    }
                }
            }
            if (Inheritance.call(bestHighScore.?, "getId", .{  }) != -1) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Removing Lowest HighScore: ") }).?, "appendlong", .{ Inheritance.number(i64, Inheritance.call(bestHighScore.?, "getScore", .{  })) }))), self, Inheritance.fieldPointer(self.commonStrings.?, "LOAD").* });
                _ = Inheritance.call(recordStore.?, "deleteRecord", .{ Inheritance.call(bestHighScore.?, "getId", .{  }) });
            }
        }
        // catch (RecordStoreException e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("removeLowestHighScore"), e });
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("removeLowestHighScore"), e });
        { // finally
            { // try
                if (!Object.isNull(recordStore)) {
                    _ = Inheritance.callStatic(PreLogUtil, "put", .{ String.literal("Closing RecordStore"), self, String.literal("removeLowestHighScore") });
                    _ = Inheritance.call(recordStore.?, "closeRecordStore", .{  });
                }
            }
            // catch (RecordStoreException e):
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("removeLowestHighScore"), e });
        }
    }
    

    pub fn load(self: *Self) void {
        var recordStore: ?*RecordStore = Inheritance.upcast(?*RecordStore, (jclinit_N70370: { Inheritance.clinit(NullRecordStore); break :jclinit_N70370 Inheritance.Declaring(NullRecordStore, "NULL_RECORD_STORE").NULL_RECORD_STORE; }));
        { // try
            recordStore = Inheritance.upcast(@TypeOf(recordStore), Inheritance.callStatic(RecordStore, "openRecordStore", .{ Inheritance.call(self, "getRecordId", .{ self.abeClientInformation }), true }));
            _ = Inheritance.call(self, "setList", .{ BasicArrayListD.create() });
            const recordEnum: ?*RecordEnumeration = Inheritance.upcast(?*RecordEnumeration, Inheritance.call(recordStore.?, "enumerateRecords", .{ (jclinit_N70764: { Inheritance.clinit(NullRecordFilter); break :jclinit_N70764 Inheritance.Declaring(NullRecordFilter, "NULL_RECORD_FILTER").NULL_RECORD_FILTER; }), (jclinit_N70780: { Inheritance.clinit(NullRecordComparator); break :jclinit_N70780 Inheritance.Declaring(NullRecordComparator, "NULL_RECORD_COMPARATOR").NULL_RECORD_COMPARATOR; }), true }));
            var recordAsBytes: []i8 = &.{};
            var byteArrayInputStream: ?*ByteArrayInputStream = null;
            var inputStream: ?*DataInputStream = null;
            while (Inheritance.call(recordEnum.?, "hasNextElement", .{  })) {
                const id: i32 = Inheritance.call(recordEnum.?, "nextRecordId", .{  });
                recordAsBytes = Inheritance.upcast(@TypeOf(recordAsBytes), Inheritance.call(self.tsUtil.?, "getRecord", .{ recordStore, id }));
                if (!Object.isNull(recordAsBytes)) {
                    byteArrayInputStream = Inheritance.callStatic(ByteArrayInputStream, "create1", .{ recordAsBytes });
                    inputStream = Inheritance.callStatic(DataInputStream, "create1", .{ byteArrayInputStream });
                    { // try
                        const name: ?*String = Inheritance.upcast(?*String, Inheritance.call(inputStream.?, "readUTF", .{  }));
                        const score: i64 = Inheritance.call(inputStream.?, "readLong", .{  });
                        const newHighScore: ?*HighScore = Inheritance.callStatic(HighScore, "create4", .{ id, name, (jclinit_N71272: { Inheritance.clinit(GameInfo); break :jclinit_N71272 Inheritance.Declaring(GameInfo, "NONE").NONE; }), score });
                        const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "getList", .{  }));
                        const size: i32 = Inheritance.call(list.?, "size", .{  });
                        var lastIndex: i32 = size;
                        {
                            var index: i32 = 0;
                            while (index < size) : (index += 1) {
                            const highScore: ?*HighScore = Inheritance.upcast(?*HighScore, Inheritance.cast(?*HighScore, Inheritance.fieldPointer(list.?, "objectArray").*[@intCast(index)]));
                            if (Object.same(Inheritance.call(self.recordComparatorInterface.?, "compare", .{ Inheritance.call(newHighScore.?, "getAsBytes", .{  }), Inheritance.call(highScore.?, "getAsBytes", .{  }) }), (jclinit_N71576: { Inheritance.clinit(RecordComparator); break :jclinit_N71576 Inheritance.Declaring(RecordComparator, "PRECEDES").PRECEDES; }))) {
                                lastIndex = index;
                                break;
                            }
                            }
                        }
                        _ = Inheritance.call(list.?, "addAt", .{ lastIndex, newHighScore });
                    }
                    // catch (EOFException e):
//                         _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("EOF"), self, Inheritance.fieldPointer(self.commonStrings.?, "LOAD").*, e });
//                         std.debug.panic("{any}", .{e});
                }
            }
        }
        // catch (RecordStoreNotFoundException e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("No High Scores"), self, Inheritance.fieldPointer(self.commonStrings.?, "LOAD").*, e });
        // catch (RecordStoreException e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "UNKNOWN").*, self, Inheritance.fieldPointer(self.commonStrings.?, "LOAD").*, e });
        // catch (IOException e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "UNKNOWN").*, self, Inheritance.fieldPointer(self.commonStrings.?, "LOAD").*, e });
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "UNKNOWN").*, self, Inheritance.fieldPointer(self.commonStrings.?, "LOAD").*, e });
        { // finally
            { // try
                if (!Object.isNull(recordStore)) {
                    _ = Inheritance.callStatic(PreLogUtil, "put", .{ String.literal("Closing RecordStore"), self, Inheritance.fieldPointer(self.commonStrings.?, "LOAD").* });
                    _ = Inheritance.call(recordStore.?, "closeRecordStore", .{  });
                }
            }
            // catch (RecordStoreException e):
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "LOAD").*, e });
        }
    }
    

    pub fn isTooManyHighScores(self: *Self) bool {
        if (!Object.isNull(Inheritance.call(self, "getList", .{  })) and Inheritance.call(Inheritance.call(self, "getList", .{  }).?, "size", .{  }) < self.MAXHIGHSCORES) {
            return false;
        } else {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("HighScores RecordStore Max Reached: ") }).?, "appendint", .{ self.MAXHIGHSCORES }))), self, String.literal("isTooManyHighScores") });
            return true;
        }
    }
    

    // throws Exception
    pub fn isBestScore(self: *Self, newHighScore: ?*HighScore) bool {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        { // try
            if (!Inheritance.call(self, "isTooManyHighScores", .{  })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Slot Available for a High Score"), self, String.literal("isBestScore") });
                return true;
            } else {
                const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "getList", .{  }));
                const size: i32 = Inheritance.call(list.?, "size", .{  });
                {
                    var index: i32 = 0;
                    while (index < size) : (index += 1) {
                    const highScore: ?*HighScore = Inheritance.upcast(?*HighScore, Inheritance.cast(?*HighScore, Inheritance.fieldPointer(list.?, "objectArray").*[@intCast(index)]));
                    if (Object.same(Inheritance.call(self.recordComparatorInterface.?, "compare", .{ Inheritance.call(newHighScore.?, "getAsBytes", .{  }), Inheritance.call(highScore.?, "getAsBytes", .{  }) }), (jclinit_N72799: { Inheritance.clinit(RecordComparator); break :jclinit_N72799 Inheritance.Declaring(RecordComparator, "FOLLOWS").FOLLOWS; }))) {
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Obtained a High Score"), self, String.literal("isBestScore") });
                        return true;
                    }
                    }
                }
            }
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Not a High Score"), self, String.literal("isBestScore") });
            return false;
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "ADD").*, e });
//             std.debug.panic("{any}", .{e});
    }
    

    pub fn toString(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.valueOf(&self.base) });
        const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "getList", .{  }));
        const size: i32 = Inheritance.call(list.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const highScore: ?*HighScore = Inheritance.upcast(?*HighScore, Inheritance.cast(?*HighScore, Inheritance.fieldPointer(list.?, "objectArray").*[@intCast(index)]));
            _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(highScore.?, "getScoreString", .{  }) });
            _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "COMMA_SEP").* });
            }
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
};

