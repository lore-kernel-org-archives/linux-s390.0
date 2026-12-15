Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797301509;
	b=NE2NVgD959Px/gaKjMbdzHw11nIulU9+JeALjl4qB95or3bGdRQzySr2Qmm07O7t38WS
	 FMcveDb2MEq104Yo7SW1AqD2FiCABFZxbQkivOT1cgbSJaEobjlFUPMM0I7xrIJCmMWj/
	 tcxWIOdSB7sdjTa6LtwvetS6o+hRV+XEA00IZtkWegHIehJ8T4BUdIk27EmqLujliXZml
	 HEhFFTdE3WaQxe0deQY7eTM1MW/Hzoo1AVoadzi76dyDcwvOai3UDWLiUXVt4IbkGBSVl
	 P52xPAkkirNqB57EzJAJOjRWIncLxIXIX9+xC3CAsZSUa++l894S9tNg03OaLbdgWBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301509;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=NXFbo/tGRpfASBqRuyb7duTj1RE5FgJHfrAdFPtP4TE=;
	b=wVP95lUwsnEGGJqbYkZOMRmfiGhyM9Yn2rguB5am5HaDxZTgf3aqMnamIb6w/XSWNxFc
	 P55ILT34mDImdym/lGtsHHhkJzM9C9vMefJjAQwYJxs3dbIx5ZhJ7M51dzUTIKX8C9qSk
	 yjA/qWMAOm8DtjjmbEeVbXHWgxC5gtAR3/wi1D1dsOmMzaXQi1EXauPlKasAFG6k8HZic
	 OKp79YeybzEquIekKxBPU30cvst+FvMc0lStf5KX/8ssHrXEOCWnpbWJ39H1rirfMNYQw
	 GV3c0LBnPc4DLsBgm1v2USyiQbJygTjMSuAIAzFx467WlhSi/nZj69oH5lHgUuE/yzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=g2JVi1Bo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.3
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010003.outbound.protection.outlook.com [52.101.56.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A298606A696;
	Tue, 15 Dec 2026 02:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A298606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=g2JVi1Bo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=leh5CL4god65xLhCE916LZtUJJen3gN3ZJD9GP59aZOnyOialo9bW/B2Qtl/+aynC/z4QGUjQVH0iLdqO1RGF3M0vqrbBiAE7ia3yRH7tv7RK0//Bopa6d1i/Hj7kG0+ihUfbCOOMboJvbcEbngFgUaXOaZhaXEvR4o12CEIJypgCWfPYVMtScHucG3HjtNpaU67fB3CuM/JygejOlpcq+NPFuN7DPDfPQe9A/Vp98iSWtObe3rXrLKvJikMuSNME6/2ae/8gV9mPqNejTho9bL8hqfzG1UYyaxyZ4AZDm3Sil8RNLTvrs/4vSisSqPedLWzKg6Dl8iQ+kUmYUVPGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NXFbo/tGRpfASBqRuyb7duTj1RE5FgJHfrAdFPtP4TE=;
 b=vw/J70tJrH6+p4b2p2Kap26rQmhxL3v+c98RJt5b/Ln7ARR4vE4sa5H6kseu/1A4eiGie2USRb7rURjQ6oTARwSEmxnT44Nze9tvxqs3u09Z3EOIthP2IxoKjH59BqCMPK/4gkXKEZv5yElV4TD4Bh4uYE5eYOtH7Ae2S+GIOGHcSSZBi07ka9XZToak2yUDpD5dpCZyB6YMEi45o4ieTJn1L/ofnNyE0cr18ATJkmr0wNkvE64Nqsa0VDS+q+lIxwkvEaIKFsW/r54PsujsYlUOeVgn5E1fD8SYPPF4+3X937MRE2HunC5+tX/crfoZrGn3tKnsGT1itbirhaPMUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NXFbo/tGRpfASBqRuyb7duTj1RE5FgJHfrAdFPtP4TE=;
 b=g2JVi1BovsEv/GuTlq71SDLd57+DYXzBaexa5oLT8pgcv8Jiek0kF8KHKT6kTa4oaP2IuVnVGWntThN2oPVJzCOnKiyoRShtoUXU37yvjVacRSGVxjlkaDnFklyn8BhqdSAhZSJH2xwQUfJ0/V8HtF/U4oiuAzPeYxkT1gnm0DFFoFvZQjiyJyKvnaG0I2OxoYwp3HQiMi0Q6wt8VaA1QTXYC7vNV/JC6O0IAQwojFkpmmQZKdNH//spDDE6nj3yDx684d/RCiZcmhbkDi0EzNh6FZUVtlGOSj0n8YCZCGNcRXGUP/pQwwqXc/skVPoifdnrbHCKZCjRdqktD5jq7g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by SJ2PR12MB9005.namprd12.prod.outlook.com (2603:10b6:a03:53d::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 02:25:00 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 02:25:00 +0000
From: Yury Norov <ynorov@nvidia.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Yury Norov <ynorov@nvidia.com>,
	Yury Norov <yury.norov@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrea Righi <arighi@nvidia.com>,
	Ben Segall <bsegall@google.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Ilya Leoshkevich <iii@linux.ibm.com>,
	Johan Hovold <johan@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Maxim Kuvyrkov <maxim.kuvyrkov@grdncc.com>,
	Mel Gorman <mgorman@suse.de>,
	Mete Durlu <meted@linux.ibm.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sven Schnelle <svens@linux.ibm.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-s390@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: [PATCH v2 5/6] virt: steal_governor: restart sampling immediately after CPU hotplug
Date: Mon, 14 Dec 2026 21:24:47 -0500
Message-ID: <20261215022449.1757605-6-ynorov@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215022449.1757605-1-ynorov@nvidia.com>
References: <20261215022449.1757605-1-ynorov@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BN9PR03CA0033.namprd03.prod.outlook.com
 (2603:10b6:408:fb::8) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|SJ2PR12MB9005:EE_
X-MS-Office365-Filtering-Correlation-Id: c8600db8-426e-4133-eb58-08df5a529e78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|10070799003|7416014|376014|22082099003|18002099003|10067099003|261021121427099003|261022075727099003|261026140227099003|261028144727099003|261021123027099003|261026121527099003|261022105027099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	NFYeXcS9kVV44IXi+3YaStV7sb6ZnXVsv9RqW354NOEtdYlSVop4UO4PUWpWcVhT9TGcRIC7iZse9EnWWJouvOfyqs4Qrqhvar5CwOxpH6r6SAl2S4zNPHgrUMcmZslqghYiCnAJ9OAlujnTaeOo6uhdHhgujF32iHJc5gybHdOUe+vP0VYlHRfkab8C22MGvwPM90itkrPpDLOCmV7hgd94re/bTv1hAIkIql2ioDqTgfEmnbbTcomsJQlnFTyAAj9e/rDh8Xclu9EXHKyf3N2n0bIxMQl7PDWBodo2fsMbU5jOtJ8pU0iKsVQBKhcs4ETQ9KJ3El5yEaHP4FhW7WkbdrmQhxJtWkBzicgOxqDpjoqIUbdLI4N+midBASKvTrMDZJbxTMFPKGPCcuXdjY0N9vdtkZIE7NKkqsgwbzaEq34VHCNf3kWtND5aOn1aClB2Rdp9NPFnm8nhJNPsg7pYzImdC/rXRqbsRymqUvfrYeU3x64r2rdp41f14YFElWM8Y+pAl/qoiSyt0ZA0dySVvnu2idl864zxXur0Dd/Im3U7e9LzKRE6HYk8Ka+5Rmq47w5fxnBr7yx12g7uLNSPil8KeVBj06dv3QqQEZStGqB36SpmlnCwX8lZyiFlvR5IKTUq58sLpCQgTC5QIoTKR664i97n3Aqv5gjdNNU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(10070799003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261022105027099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?F7rKLBipkkhIy59lSSoPeYVjEQCKe8lxLMw8LAYOg1/NvTKW108cfM4q3TQc?=
 =?us-ascii?Q?arvyNwT5arinfELIcsjppyuQJlvx/WhpVekdQVW+baBgj+/Nxi6UQhGDY93v?=
 =?us-ascii?Q?N6HsZvArSRYOlBnqM2j3IPX9u/F/ywc0BWNCdVWXCfdRFuw2hMILswO6Lw8u?=
 =?us-ascii?Q?y/qWx0XT7XRKrXVJ+Ri4t1k2/C9QEN98ApNWgZNF+O3L4nS2TOfrVLiLYk2A?=
 =?us-ascii?Q?2uDX8ZmlLpY1qeTFJJZArrMXW4Z4k0Ygq9q6905nF2x4QooiyJux/JFKSyoD?=
 =?us-ascii?Q?FLleF+SuP4IMsuPMEe1w8Gow0/2xSuykZI2FJ4dEAW2uoFoxrysRE6STot26?=
 =?us-ascii?Q?aDWFZxa8u+8gx/dABA1Bvw4REvx5WqQgTMNJzyY8GTY3rEZc3IfhYlDs3l2q?=
 =?us-ascii?Q?rKsvKHmuqe2GlmtwYp6r9ukB/YFp63+TlO5kqOUKLFdQa8PIcrmXdrD2IdMm?=
 =?us-ascii?Q?D71KYd6KwJIb43RBc9T+x0jcPyBGatn4il/q5pb4BTYiiWosaGTBYGbynYX9?=
 =?us-ascii?Q?b1PhxiuVSLNAuAb1W2gY3VbAEiqxVzGs2yYDrtY0dkPIB8pN8RFCT+6M7zKE?=
 =?us-ascii?Q?ztvuty/ylHuq5JNy245o++9CSxK7YQt8+qFeCv4mA2IIieI5ODi22YXczn0N?=
 =?us-ascii?Q?acKqamlHiWVpe6rQjHF7FSHWTbJqYcdqF1FfRMEPnkRZyDWGGYz2kjWUENMj?=
 =?us-ascii?Q?az0dB8CnM7LWt7vStep3NHshEAKAa46B53kCYeutTLJVnW3V398BJL6CU6w8?=
 =?us-ascii?Q?1tZ4YC5kDNG8rdI9aZjqM+A4TgOpSkbzygnI2W6cw44XMDH6SohPuG2DiTNB?=
 =?us-ascii?Q?uspRmXlDsW1+0W0gFp9SWwF3lyy8jdiE44iToDzRkxBXh6nNuoqfyiwWq7LP?=
 =?us-ascii?Q?fA+JjT7Czih5w+HI/w5jBSedLg634oNf9iyspQchnrMhy/8Oy4NXj6SGA82U?=
 =?us-ascii?Q?f58GW7qx+8l/CD4disbHFmxWhGMiZ5R9atmrnDA3Qs13GXGruc87HkOBlTB0?=
 =?us-ascii?Q?Qi4zbDLtRvFn+TTowg5OFTdYskJ5K72Y1eZH5r9KMkD5/z+m8ehptSazKa93?=
 =?us-ascii?Q?eSvRKjbpMxHVZOS3DXFca9A5vZIoePAUsBwgrW55lvf9Lo4asSy82ZKHsBGd?=
 =?us-ascii?Q?YZTEPzTH8l6XZwgph3p3R6V3fOm8Rso5NuP6P9EFMsytfk2KOn8K7sjkbd9Z?=
 =?us-ascii?Q?3m1yWG1G5TheL/oxxWGIpbpgxDDzBmrhULwoKQ+QgHhRgHwzG7EkQoK1idG5?=
 =?us-ascii?Q?vJMzSyRPOOMZaAmv3IADUFpFVXNr57MXfzfdCV2mekCMd+GNSskLHaiki9AR?=
 =?us-ascii?Q?1vETCOPPWEz2uzSoykNZLWlhVsJVJh0LAuq8l0CwXjW111IkiAwdwWPUBZac?=
 =?us-ascii?Q?LWgiyBaREPTbC0X6Sr8BPyy1Frh/zDWSqAZ63xGY1r7sBraJevjrvv2/oGVx?=
 =?us-ascii?Q?LQkKixgojAWY1AAXCWzX6utp2pvjI6Uk2loGlxrDbPs6Y0ddi7x4c6i9DFrT?=
 =?us-ascii?Q?tu1Klor/smodzcW/bn+UTmqxRWadCIuXj+kf9bRBJCbMvueolKZcHyZ7+uAd?=
 =?us-ascii?Q?dcjM10Dg8So9lxok3rWLhOEB8J/C2sE4oWsoNdLwslrAXXSYgW8JYnLo9/OE?=
 =?us-ascii?Q?CwzdYANNT9rZ9hwiyxTzY/DM/7U263chZvg5PX9/YqOfapB8JmIBJdFGBLdc?=
 =?us-ascii?Q?gq7HYZ5a1nzqtzKWle9/x43pplinbTlIjs9P+cN9/xjmGboD2H1eqEhmmQwL?=
 =?us-ascii?Q?FqKNG8POlrexS+Kg8eP8dD0sG22JBtP1hA6iHgQFVNRtBnAUfimA?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c8600db8-426e-4133-eb58-08df5a529e78
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 02:25:00.5345
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PoMh+96EBvliqPARJvcLCNI8+Xu6Q99ylEW2V+pkOFpq9x+jcWnFRusjhhhu3qTvTScU2pHKdr+mxTpAK05GXQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9005

CPU hotplug between samples can distort the calculated steal ratio because
the governor divides accumulated steal time by the current active CPU
count, even when that count changed during the sampling interval.

Checking num_active_cpus() doesn't account for cases where CPUs go online
and offline such that the total number of active CPUs doesn't change. So,
implement the sampling restart on hotplug event.

Drop "stopping" from the error messages. The worker returns without
requeueing itself, but a later CPU hotplug event can queue it again
and restart sampling.

On my VM with four or eight vCPUs, steal normally hovers around 3%.
Offlining half the vCPUs repeatedly triggered the governor.

For example, assume a constant 3% steal rate on each CPU, with four active
CPUs for 900ms followed by two active CPUs for 100ms. The accumulated
steal time is:

    4 * 900ms * 3% + 2 * 100ms * 3% = 108ms + 6ms = 114ms

The elapsed time is 1000ms. Using the final count of two active CPUs, the
governor calculates:

    114ms / (2 * 1000ms) = 5.7%

This exceeds the default 5% high threshold, even though the actual steal
rate stayed at 3%. Using the CPU counts over the whole interval gives:

    114ms / (4 * 900ms + 2 * 100ms) = 3%

To reproduce this, pin four busy vCPUs of a QEMU/KVM guest to separate
host CPUs and run a competing task on each host CPU for 3.4ms every
100ms. Offline two vCPUs about 850ms into a one-second sampling
interval.

The following table shows the steal ratio calculated by the original
governor (Current), the ratio weighted by the time each CPU was active
(True), and the first complete sample after hotplug with the fix applied:

	Current   True   This fix
  1.	   5.98   3.24       3.42
  2.	   6.01   3.32       3.52
  3.	   6.40   3.46       3.31
  4.	   6.11   3.35       3.27
  5.	   6.34   3.43       3.42

The original governor dropped one of the two remaining preferred CPUs
in all five runs. With the fix applied, both remained preferred.

Fixes: 27d47ebce4d6 ("virt/steal_governor: Implement steal_governor policy loop")
Signed-off-by: Yury Norov <ynorov@nvidia.com>
---
 drivers/virt/steal_governor.c | 41 ++++++++++++++++++++++++++++++-----
 1 file changed, 36 insertions(+), 5 deletions(-)

diff --git a/drivers/virt/steal_governor.c b/drivers/virt/steal_governor.c
index 311bd1ea0f20..3d35b242c863 100644
--- a/drivers/virt/steal_governor.c
+++ b/drivers/virt/steal_governor.c
@@ -14,6 +14,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/cleanup.h>
+#include <linux/cpuhotplug.h>
 #include <linux/cpuhplock.h>
 #include <linux/cpumask.h>
 #include <linux/init.h>
@@ -41,6 +42,8 @@ struct steal_governor {
 	unsigned long		delay;
 	unsigned int		high_threshold;
 	unsigned int		low_threshold;
+	int			hp_state;
+	bool			sample_invalidated;
 	struct delayed_work	work;
 };
 
@@ -196,12 +199,12 @@ static bool preferred_cpus_valid(void)
 	lockdep_assert_cpus_held();
 
 	if (cpumask_empty(cpu_preferred_mask)) {
-		pr_err("empty preferred mask. stopping\n");
+		pr_err("empty preferred mask\n");
 		return false;
 	}
 
 	if (!cpumask_subset(cpu_preferred_mask, cpu_active_mask)) {
-		pr_err("preferred: %*pbl is not subset of active: %*pbl, stopping\n",
+		pr_err("preferred: %*pbl is not a subset of active: %*pbl\n",
 		       cpumask_pr_args(cpu_preferred_mask),
 		       cpumask_pr_args(cpu_active_mask));
 		return false;
@@ -210,6 +213,13 @@ static bool preferred_cpus_valid(void)
 	return true;
 }
 
+static int hotplug_callback(unsigned int cpu)
+{
+	sg_ctx.sample_invalidated = true;
+	mod_delayed_work(system_percpu_wq, &sg_ctx.work, 0);
+	return 0;
+}
+
 static void steal_governor_loop(struct work_struct *work)
 {
 	u64 curr_steal, delta_steal, delta_ns, steal_ratio;
@@ -225,6 +235,11 @@ static void steal_governor_loop(struct work_struct *work)
 	sg_ctx.steal = curr_steal;
 	sg_ctx.time = now;
 
+	if (sg_ctx.sample_invalidated) {
+		sg_ctx.sample_invalidated = false;
+		goto requeue_work;
+	}
+
 	/*
 	 * steal_ratio = (delta_steal * 100*100)/(delta_ns * num_cpus())
 	 * To avoid possible overflow, divide the denominator early.
@@ -246,11 +261,14 @@ static void steal_governor_loop(struct work_struct *work)
 		return;
 	}
 
-	schedule_delayed_work(&sg_ctx.work, sg_ctx.delay);
+requeue_work:
+	mod_delayed_work(system_percpu_wq, &sg_ctx.work, sg_ctx.delay);
 }
 
 static int __init steal_governor_init(void)
 {
+	int ret;
+
 #ifdef CONFIG_XEN
 	if (xen_initial_domain()) {
 		pr_err("Cannot load in Xen Dom0 (Host OS). Driver is for guests only.\n");
@@ -265,8 +283,20 @@ static int __init steal_governor_init(void)
 	}
 
 	INIT_DELAYED_WORK(&sg_ctx.work, steal_governor_loop);
-	sg_ctx.steal = get_system_steal_time();
-	sg_ctx.time = ktime_get();
+	/* Lock to prevent unobserved hotplug event during setup. */
+	scoped_guard(cpus_read_lock) {
+		sg_ctx.steal = get_system_steal_time();
+		sg_ctx.time = ktime_get();
+		sg_ctx.sample_invalidated = false;
+		ret = cpuhp_setup_state_nocalls_cpuslocked(CPUHP_AP_ONLINE_DYN,
+							 "virt/steal_governor:online",
+							 hotplug_callback,
+							 hotplug_callback);
+	}
+	if (ret < 0)
+		return ret;
+	sg_ctx.hp_state = ret;
+
 	schedule_delayed_work(&sg_ctx.work, sg_ctx.delay);
 	pr_info("enabled. interval: %ums, high_threshold: %u, low_threshold: %u\n",
 		jiffies_to_msecs(sg_ctx.delay), sg_ctx.high_threshold, sg_ctx.low_threshold);
@@ -277,6 +307,7 @@ static int __init steal_governor_init(void)
 static void __exit steal_governor_exit(void)
 {
 	disable_delayed_work_sync(&sg_ctx.work);
+	cpuhp_remove_state_nocalls(sg_ctx.hp_state);
 	guard(cpus_read_lock)();
 	reset_preferred_cpumask();
 	pr_info("disabled\n");
-- 
2.53.0

