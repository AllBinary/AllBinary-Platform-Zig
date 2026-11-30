// Generated Code Do Not Modify
// package org.allbinary.media.audio

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const PlayerListener = @import("javax/microedition/media/PlayerListener.zig").PlayerListener;
// const MediaPlayer = @import("android/media/MediaPlayer.zig").MediaPlayer;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonLabels = @import("org/allbinary/string/CommonLabels.zig").CommonLabels;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const AndroidMediaPlayerWrapper = @import("org/allbinary/media/audio/AndroidMediaPlayerWrapper.zig").AndroidMediaPlayerWrapper;
const Exception = @import("java/lang/Exception.zig").Exception;
const OnBufferingUpdateListener = MediaPlayer.OnBufferingUpdateListener;
const OnPreparedListener = MediaPlayer.OnPreparedListener;
const OnErrorListener = MediaPlayer.OnErrorListener;
const OnCompletionListener = MediaPlayer.OnCompletionListener;

pub const AndroidMediaPlayerWrapperListener = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener";
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    androidMediaPlayerWrapper: ?*AndroidMediaPlayerWrapper = null,
    mOnBufferingUpdateListener: ?*OnBufferingUpdateListener = null,
    mOnPreparedListener: ?*OnPreparedListener = null,
    mOnErrorListener: ?*OnErrorListener = null,
    mOnCompletionListener: ?*OnCompletionListener = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.androidMediaPlayerWrapper = Inheritance.upcast(?*AndroidMediaPlayerWrapper, (jclinit_N65854: { Inheritance.clinit(AndroidMediaPlayerWrapper); break :jclinit_N65854 Inheritance.Declaring(AndroidMediaPlayerWrapper, "NULL_ANDROID_MEDIA_PLAYER_WRAPPER").NULL_ANDROID_MEDIA_PLAYER_WRAPPER; }));
        this.mOnBufferingUpdateListener = Inheritance.upcast(?*OnBufferingUpdateListener, Inheritance.withOuter(Inheritance.callStatic(AndroidMediaPlayerOnBufferingUpdateListener, "create1", .{ this }), this));
        this.mOnPreparedListener = Inheritance.upcast(?*OnPreparedListener, Inheritance.withOuter(Inheritance.callStatic(AndroidMediaPlayerOnPreparedListener, "create1", .{ this }), this));
        this.mOnErrorListener = Inheritance.upcast(?*OnErrorListener, Inheritance.withOuter(Inheritance.callStatic(AndroidMediaPlayerOnErrorListener, "create1", .{ this }), this));
        this.mOnCompletionListener = Inheritance.upcast(?*OnCompletionListener, Inheritance.withOuter(Inheritance.callStatic(AndroidMediaPlayerOnCompletionListener, "create1", .{ this }), this));
    }
    

    pub fn create1(androidMediaPlayerWrapper: ?*AndroidMediaPlayerWrapper) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(androidMediaPlayerWrapper);
        return this;
    }

    pub fn jinit1(this: *Self, androidMediaPlayerWrapper: ?*AndroidMediaPlayerWrapper) void {
        _ = &this;
        this.initFields();
        { // try
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "START").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
            this.androidMediaPlayerWrapper = androidMediaPlayerWrapper;
            const mediaPlayer: ?*MediaPlayer = Inheritance.upcast(?*MediaPlayer, Inheritance.receiver(androidMediaPlayerWrapper.?, "getMediaPlayer").getMediaPlayer());
            _ = Inheritance.call(mediaPlayer.?, "setOnCompletionListener", .{ this.mOnCompletionListener });
            _ = Inheritance.call(mediaPlayer.?, "setOnBufferingUpdateListener", .{ this.mOnBufferingUpdateListener });
            _ = Inheritance.call(mediaPlayer.?, "setOnPreparedListener", .{ this.mOnPreparedListener });
            _ = Inheritance.call(mediaPlayer.?, "setOnErrorListener", .{ this.mOnErrorListener });
        }
        // catch (Exception e):
//             _ = Inheritance.call(this.logUtil.?, "put", .{ Inheritance.fieldPointer(this.commonStrings.?, "EXCEPTION").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").*, e });
    }
    pub const MediaPlayerOnBufferingUpdateListener = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.media.audio.MediaPlayerOnBufferingUpdateListener";
        jouter: ?*Self = null,
    // Implements OnBufferingUpdateListener

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &this;
    }
        

        pub fn onBufferingUpdate(self: *Self1, mediaPlayer: ?*MediaPlayer, i: i32) void {
            _ = mediaPlayer;
            _ = i;
            _ = &self;
        }
    };
    pub const MediaPlayerOnPreparedListener = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.media.audio.MediaPlayerOnPreparedListener";
        jouter: ?*Self = null,
    // Implements OnPreparedListener

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &this;
    }
        

        pub fn onPrepared(self: *Self1, mp: ?*MediaPlayer) void {
            _ = mp;
            _ = &self;
        }
    };
    pub const MediaPlayerOnErrorListener = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.media.audio.MediaPlayerOnErrorListener";
        jouter: ?*Self = null,
    // Implements OnErrorListener

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &this;
    }
        

        pub fn onError(self: *Self1, mp: ?*MediaPlayer, what: i32, extra: i32) bool {
            _ = mp;
            _ = what;
            _ = extra;
            _ = &self;
            return false;
        }
    };
    pub const MediaPlayerOnCompletionListener = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.media.audio.MediaPlayerOnCompletionListener";
        jouter: ?*Self = null,
    // Implements OnCompletionListener

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &this;
    }
        

        pub fn onCompletion(self: *Self1, mp: ?*MediaPlayer) void {
            _ = mp;
            _ = &self;
        }
    };
    pub const AndroidMediaPlayerOnBufferingUpdateListener = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.media.audio.AndroidMediaPlayerOnBufferingUpdateListener";
        base: MediaPlayerOnBufferingUpdateListener = undefined,
        jouter: ?*Self = null,
        ON_BUFFERING_UPDATE: ?*String = null,
        androidMediaPlayerWrapperListener: ?*AndroidMediaPlayerWrapperListener = null,

    fn initFields(this: *Self1) void {
            this.ON_BUFFERING_UPDATE = String.literal("onBufferingUpdate()");
            
    }
        

        pub fn create1(androidMediaPlayerWrapperListener: ?*AndroidMediaPlayerWrapperListener) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit1(androidMediaPlayerWrapperListener);
            return this;
        }

        pub fn jinit1(this: *Self1, androidMediaPlayerWrapperListener: ?*AndroidMediaPlayerWrapperListener) void {
            _ = &this;
        Inheritance.construct(&this.base, "create", .{});
            this.initFields();
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
            Inheritance.bindOverrides(this);
        }
        

        pub fn onBufferingUpdate(self: *Self1, mediaPlayer: ?*MediaPlayer, i: i32) void {
            _ = mediaPlayer;
            const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
            _ = Inheritance.call(logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Update buffer: ") }).?, "appendint", .{ i }).?, "append", .{ String.literal("%") }))), self, self.ON_BUFFERING_UPDATE });
            _ = Inheritance.call(self.androidMediaPlayerWrapperListener.?.androidMediaPlayerWrapper.?, "update", .{ (jclinit_N67162: { Inheritance.clinit(PlayerListener); break :jclinit_N67162 Inheritance.Declaring(PlayerListener, "DEVICE_UNAVAILABLE").DEVICE_UNAVAILABLE; }) });
        }
    };
    pub const AndroidMediaPlayerOnPreparedListener = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.media.audio.AndroidMediaPlayerOnPreparedListener";
        base: MediaPlayerOnPreparedListener = undefined,
        jouter: ?*Self = null,
        ON_PREPARE: ?*String = null,
        androidMediaPlayerWrapperListener: ?*AndroidMediaPlayerWrapperListener = null,

    fn initFields(this: *Self1) void {
            this.ON_PREPARE = String.literal("onPrepare()");
            
    }
        

        pub fn create1(androidMediaPlayerWrapperListener: ?*AndroidMediaPlayerWrapperListener) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit1(androidMediaPlayerWrapperListener);
            return this;
        }

        pub fn jinit1(this: *Self1, androidMediaPlayerWrapperListener: ?*AndroidMediaPlayerWrapperListener) void {
            _ = &this;
        Inheritance.construct(&this.base, "create", .{});
            this.initFields();
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
            Inheritance.bindOverrides(this);
        }
        

        pub fn onPrepared(self: *Self1, mp: ?*MediaPlayer) void {
            _ = mp;
            const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
            _ = Inheritance.call(logUtil.?, "putF", .{ Inheritance.fieldPointer(commonStrings.?, "START").*, self, self.ON_PREPARE });
            _ = Inheritance.call(self.androidMediaPlayerWrapperListener.?.androidMediaPlayerWrapper.?, "update", .{ (jclinit_N67683: { Inheritance.clinit(PlayerListener); break :jclinit_N67683 Inheritance.Declaring(PlayerListener, "DEVICE_AVAILABLE").DEVICE_AVAILABLE; }) });
        }
    };
    pub const AndroidMediaPlayerOnErrorListener = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.media.audio.AndroidMediaPlayerOnErrorListener";
        base: MediaPlayerOnErrorListener = undefined,
        jouter: ?*Self = null,
        ON_ERROR: ?*String = null,
        androidMediaPlayerWrapperListener: ?*AndroidMediaPlayerWrapperListener = null,

    fn initFields(this: *Self1) void {
            this.ON_ERROR = String.literal("onError()");
            
    }
        

        pub fn create1(androidMediaPlayerWrapperListener: ?*AndroidMediaPlayerWrapperListener) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit1(androidMediaPlayerWrapperListener);
            return this;
        }

        pub fn jinit1(this: *Self1, androidMediaPlayerWrapperListener: ?*AndroidMediaPlayerWrapperListener) void {
            _ = &this;
        Inheritance.construct(&this.base, "create", .{});
            this.initFields();
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
            Inheritance.bindOverrides(this);
        }
        

        pub fn onError(self: *Self1, mp: ?*MediaPlayer, what: i32, extra: i32) bool {
            _ = mp;
            const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
            _ = Inheritance.call(logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Inheritance.fieldPointer(CommonLabels.getInstance().?, "START_LABEL").* }).?, "append", .{ String.literal("What: ") }).?, "appendint", .{ what }).?, "append", .{ String.literal(" Extra: ") }).?, "appendint", .{ extra }))), self, self.ON_ERROR });
            _ = Inheritance.call(self.androidMediaPlayerWrapperListener.?.androidMediaPlayerWrapper.?, "update", .{ (jclinit_N68241: { Inheritance.clinit(PlayerListener); break :jclinit_N68241 Inheritance.Declaring(PlayerListener, "ERROR").ERROR; }) });
            return true;
        }
    };
    pub const AndroidMediaPlayerOnCompletionListener = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.media.audio.AndroidMediaPlayerOnCompletionListener";
        base: MediaPlayerOnCompletionListener = undefined,
        jouter: ?*Self = null,
        ON_COMPLETE: ?*String = null,
        androidMediaPlayerWrapperListener: ?*AndroidMediaPlayerWrapperListener = null,

    fn initFields(this: *Self1) void {
            this.ON_COMPLETE = String.literal("onComplete()");
            
    }
        

        pub fn create1(androidMediaPlayerWrapperListener: ?*AndroidMediaPlayerWrapperListener) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit1(androidMediaPlayerWrapperListener);
            return this;
        }

        pub fn jinit1(this: *Self1, androidMediaPlayerWrapperListener: ?*AndroidMediaPlayerWrapperListener) void {
            _ = &this;
        Inheritance.construct(&this.base, "create", .{});
            this.initFields();
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
            Inheritance.bindOverrides(this);
        }
        

        pub fn onCompletion(self: *Self1, mp: ?*MediaPlayer) void {
            _ = mp;
            const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
            _ = Inheritance.call(logUtil.?, "putF", .{ Inheritance.fieldPointer(commonStrings.?, "START").*, self, self.ON_COMPLETE });
            _ = Inheritance.call(self.androidMediaPlayerWrapperListener.?.androidMediaPlayerWrapper.?, "update", .{ (jclinit_N68791: { Inheritance.clinit(PlayerListener); break :jclinit_N68791 Inheritance.Declaring(PlayerListener, "END_OF_MEDIA").END_OF_MEDIA; }) });
        }
    };
};

