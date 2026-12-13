.class public final enum Landroid/car/define/BtDefine$BtFun;
.super Ljava/lang/Enum;
.source "BtDefine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/BtDefine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BtFun"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/car/define/BtDefine$BtFun;",
        ">;"
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/car/define/BtDefine$BtFun;

.field public static final enum A2dpNext:Landroid/car/define/BtDefine$BtFun;

.field public static final enum A2dpPlayPause:Landroid/car/define/BtDefine$BtFun;

.field public static final enum A2dpPre:Landroid/car/define/BtDefine$BtFun;

.field public static final enum A2dpStop:Landroid/car/define/BtDefine$BtFun;

.field public static final enum AcceptWaitHoldCur:Landroid/car/define/BtDefine$BtFun;

.field public static final enum Answer:Landroid/car/define/BtDefine$BtFun;

.field public static final enum Call:Landroid/car/define/BtDefine$BtFun;

.field public static final enum CallLogWriteDB:Landroid/car/define/BtDefine$BtFun;

.field public static final enum Connect:Landroid/car/define/BtDefine$BtFun;

.field public static final enum DTMF:Landroid/car/define/BtDefine$BtFun;

.field public static final enum Disconnect:Landroid/car/define/BtDefine$BtFun;

.field public static final enum GetName:Landroid/car/define/BtDefine$BtFun;

.field public static final enum GetPairList:Landroid/car/define/BtDefine$BtFun;

.field public static final enum GetPhoneList:Landroid/car/define/BtDefine$BtFun;

.field public static final enum GetPin:Landroid/car/define/BtDefine$BtFun;

.field public static final enum Hangup:Landroid/car/define/BtDefine$BtFun;

.field public static final enum HangupCurAcceptHolding:Landroid/car/define/BtDefine$BtFun;

.field public static final enum HangupWait:Landroid/car/define/BtDefine$BtFun;

.field public static final enum MergeTalking:Landroid/car/define/BtDefine$BtFun;

.field public static final enum PhonebookRequestIdle:Landroid/car/define/BtDefine$BtFun;

.field public static final enum PhonebookStart:Landroid/car/define/BtDefine$BtFun;

.field public static final enum PhonebookStop:Landroid/car/define/BtDefine$BtFun;

.field public static final enum QueryHFP:Landroid/car/define/BtDefine$BtFun;

.field public static final enum Redial:Landroid/car/define/BtDefine$BtFun;

.field public static final enum Reject:Landroid/car/define/BtDefine$BtFun;

.field public static final enum RejectOrHangup:Landroid/car/define/BtDefine$BtFun;

.field public static final enum RemovePairDevice:Landroid/car/define/BtDefine$BtFun;

.field public static final enum Reset:Landroid/car/define/BtDefine$BtFun;

.field public static final enum SetAutoAnswer:Landroid/car/define/BtDefine$BtFun;

.field public static final enum SetAutoConnect:Landroid/car/define/BtDefine$BtFun;

.field public static final enum SetName:Landroid/car/define/BtDefine$BtFun;

.field public static final enum SetPin:Landroid/car/define/BtDefine$BtFun;

.field public static final enum VoiceSwitch:Landroid/car/define/BtDefine$BtFun;

.field public static final enum VoiceToBT:Landroid/car/define/BtDefine$BtFun;

.field public static final enum VoiceToPhone:Landroid/car/define/BtDefine$BtFun;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 735
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const/4 v1, 0x0

    const-string v2, "Connect"

    invoke-direct {v0, v2, v1}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->Connect:Landroid/car/define/BtDefine$BtFun;

    .line 736
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const/4 v2, 0x1

    const-string v3, "Disconnect"

    invoke-direct {v0, v3, v2}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->Disconnect:Landroid/car/define/BtDefine$BtFun;

    .line 737
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const/4 v3, 0x2

    const-string v4, "Reset"

    invoke-direct {v0, v4, v3}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->Reset:Landroid/car/define/BtDefine$BtFun;

    .line 738
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const/4 v4, 0x3

    const-string v5, "Answer"

    invoke-direct {v0, v5, v4}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->Answer:Landroid/car/define/BtDefine$BtFun;

    .line 739
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const/4 v5, 0x4

    const-string v6, "Reject"

    invoke-direct {v0, v6, v5}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->Reject:Landroid/car/define/BtDefine$BtFun;

    .line 740
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const/4 v6, 0x5

    const-string v7, "Hangup"

    invoke-direct {v0, v7, v6}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->Hangup:Landroid/car/define/BtDefine$BtFun;

    .line 741
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const/4 v7, 0x6

    const-string v8, "RejectOrHangup"

    invoke-direct {v0, v8, v7}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->RejectOrHangup:Landroid/car/define/BtDefine$BtFun;

    .line 743
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const/4 v8, 0x7

    const-string v9, "Redial"

    invoke-direct {v0, v9, v8}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->Redial:Landroid/car/define/BtDefine$BtFun;

    .line 744
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const/16 v9, 0x8

    const-string v10, "Call"

    invoke-direct {v0, v10, v9}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->Call:Landroid/car/define/BtDefine$BtFun;

    .line 746
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const/16 v10, 0x9

    const-string v11, "DTMF"

    invoke-direct {v0, v11, v10}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->DTMF:Landroid/car/define/BtDefine$BtFun;

    .line 748
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const/16 v11, 0xa

    const-string v12, "VoiceSwitch"

    invoke-direct {v0, v12, v11}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->VoiceSwitch:Landroid/car/define/BtDefine$BtFun;

    .line 749
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const/16 v12, 0xb

    const-string v13, "VoiceToPhone"

    invoke-direct {v0, v13, v12}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->VoiceToPhone:Landroid/car/define/BtDefine$BtFun;

    .line 750
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const/16 v13, 0xc

    const-string v14, "VoiceToBT"

    invoke-direct {v0, v14, v13}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->VoiceToBT:Landroid/car/define/BtDefine$BtFun;

    .line 751
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const/16 v14, 0xd

    const-string v15, "A2dpPlayPause"

    invoke-direct {v0, v15, v14}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->A2dpPlayPause:Landroid/car/define/BtDefine$BtFun;

    .line 752
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const/16 v15, 0xe

    const-string v14, "A2dpStop"

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->A2dpStop:Landroid/car/define/BtDefine$BtFun;

    .line 753
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "A2dpNext"

    const/16 v15, 0xf

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->A2dpNext:Landroid/car/define/BtDefine$BtFun;

    .line 754
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "A2dpPre"

    const/16 v15, 0x10

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->A2dpPre:Landroid/car/define/BtDefine$BtFun;

    .line 755
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "PhonebookStart"

    const/16 v15, 0x11

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->PhonebookStart:Landroid/car/define/BtDefine$BtFun;

    .line 756
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "PhonebookStop"

    const/16 v15, 0x12

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->PhonebookStop:Landroid/car/define/BtDefine$BtFun;

    .line 757
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "QueryHFP"

    const/16 v15, 0x13

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->QueryHFP:Landroid/car/define/BtDefine$BtFun;

    .line 758
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "GetName"

    const/16 v15, 0x14

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->GetName:Landroid/car/define/BtDefine$BtFun;

    .line 759
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "SetName"

    const/16 v15, 0x15

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->SetName:Landroid/car/define/BtDefine$BtFun;

    .line 761
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "GetPin"

    const/16 v15, 0x16

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->GetPin:Landroid/car/define/BtDefine$BtFun;

    .line 762
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "SetPin"

    const/16 v15, 0x17

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->SetPin:Landroid/car/define/BtDefine$BtFun;

    .line 763
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "SetAutoAnswer"

    const/16 v15, 0x18

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->SetAutoAnswer:Landroid/car/define/BtDefine$BtFun;

    .line 764
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "SetAutoConnect"

    const/16 v15, 0x19

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->SetAutoConnect:Landroid/car/define/BtDefine$BtFun;

    .line 766
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "GetPairList"

    const/16 v15, 0x1a

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->GetPairList:Landroid/car/define/BtDefine$BtFun;

    .line 767
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "GetPhoneList"

    const/16 v15, 0x1b

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->GetPhoneList:Landroid/car/define/BtDefine$BtFun;

    .line 769
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "RemovePairDevice"

    const/16 v15, 0x1c

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->RemovePairDevice:Landroid/car/define/BtDefine$BtFun;

    .line 771
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "CallLogWriteDB"

    const/16 v15, 0x1d

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->CallLogWriteDB:Landroid/car/define/BtDefine$BtFun;

    .line 772
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "PhonebookRequestIdle"

    const/16 v15, 0x1e

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->PhonebookRequestIdle:Landroid/car/define/BtDefine$BtFun;

    .line 774
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "HangupWait"

    const/16 v15, 0x1f

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->HangupWait:Landroid/car/define/BtDefine$BtFun;

    .line 775
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "AcceptWaitHoldCur"

    const/16 v15, 0x20

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->AcceptWaitHoldCur:Landroid/car/define/BtDefine$BtFun;

    .line 776
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "HangupCurAcceptHolding"

    const/16 v15, 0x21

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->HangupCurAcceptHolding:Landroid/car/define/BtDefine$BtFun;

    .line 777
    new-instance v0, Landroid/car/define/BtDefine$BtFun;

    const-string v14, "MergeTalking"

    const/16 v15, 0x22

    invoke-direct {v0, v14, v15}, Landroid/car/define/BtDefine$BtFun;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->MergeTalking:Landroid/car/define/BtDefine$BtFun;

    const/16 v0, 0x23

    .line 733
    new-array v0, v0, [Landroid/car/define/BtDefine$BtFun;

    sget-object v14, Landroid/car/define/BtDefine$BtFun;->Connect:Landroid/car/define/BtDefine$BtFun;

    aput-object v14, v0, v1

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->Disconnect:Landroid/car/define/BtDefine$BtFun;

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->Reset:Landroid/car/define/BtDefine$BtFun;

    aput-object v1, v0, v3

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->Answer:Landroid/car/define/BtDefine$BtFun;

    aput-object v1, v0, v4

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->Reject:Landroid/car/define/BtDefine$BtFun;

    aput-object v1, v0, v5

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->Hangup:Landroid/car/define/BtDefine$BtFun;

    aput-object v1, v0, v6

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->RejectOrHangup:Landroid/car/define/BtDefine$BtFun;

    aput-object v1, v0, v7

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->Redial:Landroid/car/define/BtDefine$BtFun;

    aput-object v1, v0, v8

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->Call:Landroid/car/define/BtDefine$BtFun;

    aput-object v1, v0, v9

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->DTMF:Landroid/car/define/BtDefine$BtFun;

    aput-object v1, v0, v10

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->VoiceSwitch:Landroid/car/define/BtDefine$BtFun;

    aput-object v1, v0, v11

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->VoiceToPhone:Landroid/car/define/BtDefine$BtFun;

    aput-object v1, v0, v12

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->VoiceToBT:Landroid/car/define/BtDefine$BtFun;

    aput-object v1, v0, v13

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->A2dpPlayPause:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->A2dpStop:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->A2dpNext:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->A2dpPre:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->PhonebookStart:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x11

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->PhonebookStop:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x12

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->QueryHFP:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x13

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->GetName:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x14

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->SetName:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x15

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->GetPin:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x16

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->SetPin:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x17

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->SetAutoAnswer:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x18

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->SetAutoConnect:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x19

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->GetPairList:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->GetPhoneList:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->RemovePairDevice:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x1c

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->CallLogWriteDB:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x1d

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->PhonebookRequestIdle:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x1e

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->HangupWait:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x1f

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->AcceptWaitHoldCur:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x20

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->HangupCurAcceptHolding:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x21

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtFun;->MergeTalking:Landroid/car/define/BtDefine$BtFun;

    const/16 v2, 0x22

    aput-object v1, v0, v2

    sput-object v0, Landroid/car/define/BtDefine$BtFun;->$VALUES:[Landroid/car/define/BtDefine$BtFun;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 734
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromInt(I)Landroid/car/define/BtDefine$BtFun;
    .locals 1

    if-ltz p0, :cond_0

    .line 780
    invoke-static {}, Landroid/car/define/BtDefine$BtFun;->values()[Landroid/car/define/BtDefine$BtFun;

    move-result-object v0

    array-length v0, v0

    if-ge p0, v0, :cond_0

    invoke-static {}, Landroid/car/define/BtDefine$BtFun;->values()[Landroid/car/define/BtDefine$BtFun;

    move-result-object v0

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/car/define/BtDefine$BtFun;
    .locals 1

    .line 733
    const-class v0, Landroid/car/define/BtDefine$BtFun;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/car/define/BtDefine$BtFun;

    return-object p0
.end method

.method public static values()[Landroid/car/define/BtDefine$BtFun;
    .locals 1

    .line 733
    sget-object v0, Landroid/car/define/BtDefine$BtFun;->$VALUES:[Landroid/car/define/BtDefine$BtFun;

    invoke-virtual {v0}, [Landroid/car/define/BtDefine$BtFun;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/car/define/BtDefine$BtFun;

    return-object v0
.end method
