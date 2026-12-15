Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797301505;
	b=hTQx4vPp6eBmB8Hx6K0J2mHk2UYgW2Wt4JpqIV+DCZTPqS3gIG66I00VlusjK4kYw+qO
	 PCADR87unUyARwyq0ri4P0DTmk7pKLRe0MAgiaA1o53SIltgbC06EerJz+T7NAuv5d7iR
	 ocztuYKVVwnr4dvJtQZtL8NvXa9Psx62adjrwfXnCTqpHYwaK0K8QtiT4h38rp7gGuQyg
	 0qZAHufMT9BuAJe1q+5x/nbfPmU+W0ta5UGwKBAJbfABQbazozzSq4XjEAMhxT92hnevb
	 pJMN3A8PstJXC1E8bQtRx9EFpz4q8EuKILkDz2L3AfC0/Ql5ce8a09SOfmkVgt2N1hA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301505;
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
	bh=BmxvK9Wdw4b0ivrXLvhe5yT/5XZIFbKAHeoLCnATbR4=;
	b=CDV9Ouo56teKo/yl5XvV7fIzYmVJs58RWwYykHuVojf+5h8Qhn3Pjp3+7wEWmYjzh1lI
	 KBRZDizskC3QRRzPmhtNo1UnikwJ2s5xXmW8jI4xbCyaF6fd6S8AD5U3vndgjdomBkaEq
	 VhGWX8c18Avx/72WFqge6Tqm9mbgGvrFJLBPAhblgGwhhiDUieVxUoE7DZOwxH9qwcYMO
	 6XLf5sSi3GgMVEZlBcdzmRQuln00AQBYhONqqGTgCm5d5PR1J0DotCWRQcCSco7GMT55x
	 Ql08T1Yw1IQqcq0g+8L7/C6DrEWmFX58rAXQY8j/mSOx8/tZMOVzngM0Nc9XuSyhLwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=S3cPooAW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.67
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011067.outbound.protection.outlook.com [40.107.208.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566EF606A33B;
	Tue, 15 Dec 2026 02:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 566EF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=S3cPooAW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t0c7kbIk3NVC4XLbgiKaw0HSnOaj26oura28M8vB5rGnMc4WPMM7OwUaNXRio1skuY84J68i1jVw+JLorHyYrQRh/Bmt/F6v1LB5Rc09kHDv5EHg32Y19QtWCiTffY9Ij9A5y8gTEcBoTR0KlIRRF89hL/uIYhUm35Pxogpf1eMKt3yWlD10L1mjcwgVJyat7bZaWsEo1bgVUDvY68nMTEKtfXZy54bUJ8StFC5zyPv+2wfUjcvjppDAZ86jX/HJvLr48iT/ztoKcuAVuJav/HG1DuIA8pTSKZuC7z7ZRBb50/Jz7TXHFhNKZTcMHsvKS3mxPwZuoQhXaIrTaKPIYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BmxvK9Wdw4b0ivrXLvhe5yT/5XZIFbKAHeoLCnATbR4=;
 b=qYjJi68CCia8ZUoaaeaTJ7+IqBmBDGXDBt+rMAg1OA9b4aT28YZHTznYjGeeoAyaBUeeamvpFxycmSbu2DlYTsJOn5vYRaSe2j4EqKjEU1Fm16EC6HMDppcyggrudVqXP+u92sH+nVdwc28q5r/jgQCjocHHapIE7tSRu4KbpS0w/5U8i7BHUEGZqC3vxg/q0Waw4GnZVxaA4XTd1izbv3kMo0EzcfZWijt2bQuk2t3oHlMe7H3e6RtDXtQkRS/dHTmkXJ5sGYaF4E6ejta1ab+T7tdq0A6L8cFB/yU0fOyJhkwfI4YsXwqmR3yA/EPIcdssK0rcGyfnNx8Qt4UGWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BmxvK9Wdw4b0ivrXLvhe5yT/5XZIFbKAHeoLCnATbR4=;
 b=S3cPooAWlLKv26QNo2zUgB5JWL10nRtreaoOZKCE9R47zo5vdCOuW823twYPwOVOjy5jhV7/2elmkES3Q/S+19S3ubfET5yyPR9crqPqbSIQt2oJpB2bsUYHuse726B3Tw3EcAAmrDjiR9KTxHOaK6bNZwsPDYmitcRz9iB3Pf4eyLuG3DvPEJ66I0e7587Uvw0G+m3x98bSRxWFUhkToqyim26TqCOWapTvRU0sBtIj4g0sT4WHjfd0mdPvy12tVY44e7K/V29TSScYKvD7dUKLDUteqlZ6Hkmj0CTxOWLmlSKHQ94/kv0+MK1oK7JXPVIY2VrpEaZohS+4ZOKnNQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by SJ2PR12MB9005.namprd12.prod.outlook.com (2603:10b6:a03:53d::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 02:24:58 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 02:24:58 +0000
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
Subject: [PATCH v2 4/6] virt: steal_governor: remove the minimum elapsed-time check
Date: Mon, 14 Dec 2026 21:24:46 -0500
Message-ID: <20261215022449.1757605-5-ynorov@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215022449.1757605-1-ynorov@nvidia.com>
References: <20261215022449.1757605-1-ynorov@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BN9P221CA0007.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:408:10a::26) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: c5165f2c-aca0-4ca1-d321-08df5a529d68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|10070799003|7416014|376014|22082099003|18002099003|10067099003|261021121427099003|261022075727099003|261022113327099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	3nPHg6Q0J0r2Jd9/N2HHmQl4H6xmsbMviOV2HbjRPXYDtfaCvUf7/TKCdjU1P074BLNrC2VCV/XRXD8dPdxfOk0b5DqpbemBUj5J6ASIQuOjSmnNCnsD4tRgxMML4UmhLs7HNT1qFxD59Y68gkX6I5uTUvAZDp/DIVjHCCQrG3/ZYG/DUEhn7QyYDAJp035YIc6s3h2dNBhVN8QI53sJmxJvbwSlK+cuh6qa2ZCyHMcQLy8B7oLANe172ZiRPNVOcZAZHOuoQjUnEetfawNjGWxtftlq6fB7bte/hQ1D5qA9OBz7RbxZZay9DXLMR4irEAslzqp9Yx5rKTdpOr99E0WbuvEReFMGwgkfVooaqlcYwGDh3+oeLEuYPWjSSDW6Blj21Yrfj68YVcHTVCCQfOOqmhhBXoRzVTdUWU/I9xw09+uaNPvb5bq/yW1KxpI2dlaN513B6HQNfGXEN9CVZ90l5SV5/i6zZQv87MxEUjaquK4WFN77RKF32Fi6KmbWjORum0QGYZRr8yQIfZl51TUhJxF7Sw1RrspIGoC3twRJ07oH/9dDJw6TfSKqPYzgamcs2Ugr2Z575/PK7Ad1cpsa1aVAPKd9bbICj3iZ4+xT49kHh7rDrF/JRHP9TIS/Ksxyk3G5zF89T35delZlWnOF1NebmcFS78vS/0LQN/E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(10070799003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022075727099003)(261022113327099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3F3BmuxFoq4L1WE298iB1/dTe3IS8W6lXuwcVGIIzoYlksXQwgEBaJLqZ4v3?=
 =?us-ascii?Q?LQsY43v7L9AuNf+8t7EvnwUpiGTCCM2blbQ3OGSoXpbeodBplGYs7baAWF2Z?=
 =?us-ascii?Q?Q5C8cIYkMl3Cie81joqp+ehY3ENMRkC83rpghzBG09E/B0U+AY+mgDgYXVuD?=
 =?us-ascii?Q?lsRiuIVTTeb1N9HpZzQIP/8V1tMgtIBMfBqnRRI77a5/QDuX/WryOQkKUEhS?=
 =?us-ascii?Q?Ejil6gxhPXG4cyONno6PIUgec1MkF4n36hJr2I9lx7el8Fi34HW10/UvWzz4?=
 =?us-ascii?Q?Ptqp52P8Kq5HLyGyHlKHxc6grn6oxLPXel7xMOKLdoseELhAKODnU1Msh8ve?=
 =?us-ascii?Q?JFqJCH/A7FVUtXjRAAUzNevy17Xbba4g5B1BgMiwffHxcmHLZMG/UfDsuk0b?=
 =?us-ascii?Q?SieslPQupcSPdq/nVM7ATumAEI7mIiBqYpOEwV5KcEtCovvV5VIiRTXOiVlc?=
 =?us-ascii?Q?/D1T+tziAcjo6vmEZ/hdaMYCMVpMX6497ZKgYdScCTyEPfZ2dj6G/wLzrab3?=
 =?us-ascii?Q?m94VOfi1J4ZoGZPYtlH9k4kF4JtQobxTD/gr58aM9mD48anFsyL2YZ/ni/Ax?=
 =?us-ascii?Q?N8+cvK1NVLryfzrjDMwTk3DE4f176bCfsOIj/gI02m0N7nFyPZcjl1R2seiM?=
 =?us-ascii?Q?Liv79ByOmd2fYkAPt4N2s6LR01+SU+SlPjxQwfCsfqW1x6QXpAi7lc8Lm/Fn?=
 =?us-ascii?Q?E+w8hOaSVkCZ5kYuxh7jF5i8U5ZFzZH3ZjQ4vHRGolTtuZFFXwmoF5/36RLb?=
 =?us-ascii?Q?URQC8hYYRtnuc+fP8hKynJqVUenbjQkijDLbZkHuoTOb0pG89BZJE/MmTCZX?=
 =?us-ascii?Q?0obdpFv+HrTVrdspAytp0nCpbeDl85OgllmfOVlx5MddBpCod5zZBDjdeskW?=
 =?us-ascii?Q?szRxh4WfOAwKCbaZOhJVHmSstKe05u/RB+gt49S1c71XDyadhmaXSIRVoZbF?=
 =?us-ascii?Q?hWxrgSPOqSorktC5uaoTm9Hsc7GzLDIFF/0Izp2it7zt+HYXfFsrjjDbUiTf?=
 =?us-ascii?Q?4prEhn6CwoUqKVgOFFFoRz2VH8ne5P0bT1/iujoNJ9zokjLGSNc0YlCmlIk6?=
 =?us-ascii?Q?EzO8F0ohH55nNwhyq2eYTyRQxys2ijKIqm/PbmtU6tKnn7e94jVhb7IkDWpS?=
 =?us-ascii?Q?tF4jtSzSimE+AGg0HtAokQUZAu3+nlenT66rhoG1J5W2xxNpjxDeFfwCx+xc?=
 =?us-ascii?Q?FSw5QyLzWgkuQT8wblUdtNqfTdSgkbnYAJHZemN7OXtVLrPED9NFGLgZ77y1?=
 =?us-ascii?Q?yc366qpU2Ea6Gi2WvzHrrNywBQzfMeXjWkSXviDQiIvYUEDRhdGWETs259Y7?=
 =?us-ascii?Q?XcuRg0QEDDTjAakjheMOFs66wa6AcW3PvNH1aiDrdexDxowSjbpITHKVyj0k?=
 =?us-ascii?Q?SS8fN+1+YiF6uFeNWMI/8PS3F5Ks1WengOX/54E4TCQ+oezbvgtVJGMQF4iR?=
 =?us-ascii?Q?N9aHD4feTX2rUhuCHXpqqgD5OqjMgDiVUGm0FVdyUGYOiMnp7RwqdfjzUnLs?=
 =?us-ascii?Q?GiIE3EkbBO5AT/skuAVzkN0O9ymuJSeC5qSJZzEqmUPwk9SZm6TkupLECsQV?=
 =?us-ascii?Q?8edtQrmwc41cc5K2vI72IuofA/0rL8YbETNRyciSjtF+3jwPRPnomNGwfjWp?=
 =?us-ascii?Q?CU1cfg1684UeARERRRb1anvanJ7BovVcOuliPliERyJ1Vl7DgBabNT8XgfdY?=
 =?us-ascii?Q?6/no2MzL30drhVbn9otM9PPXZGdLJhpn5NK2Z93pJseAI7CC2cN/NEcYVCqo?=
 =?us-ascii?Q?tpaY0vS/P3SMphh7eNg2zz7OYz4OPpHHuQEzfVmx1sij3M3ZzUfX?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5165f2c-aca0-4ca1-d321-08df5a529d68
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 02:24:58.5876
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QgysBURG2NRoQuO6HmsKp/nbchY1XFazwjKHs8yTuDWoIvaHRCAkBvM7xsTJEVKEK9hfjZiHjAEF4qU2eN1T4A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9005

The governor queues its worker with a sampling interval of at least
100ms, so its one-millisecond elapsed-time check is redundant. The
existing denominator clamp already prevents division by zero when
calculating the steal ratio.

The following patch adds a hook on hotplug events. It may trigger this
error path pointlessly. Just drop it.

Signed-off-by: Yury Norov <ynorov@nvidia.com>
---
 drivers/virt/steal_governor.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/virt/steal_governor.c b/drivers/virt/steal_governor.c
index bd6aad75904e..311bd1ea0f20 100644
--- a/drivers/virt/steal_governor.c
+++ b/drivers/virt/steal_governor.c
@@ -220,11 +220,6 @@ static void steal_governor_loop(struct work_struct *work)
 	now = ktime_get();
 	delta_ns = ktime_to_ns(ktime_sub(now, sg_ctx.time));
 
-	if (unlikely(delta_ns < NSEC_PER_MSEC)) {
-		pr_err_ratelimited("work scheduled too soon delta_ns: %llu\n", delta_ns);
-		goto requeue_work;
-	}
-
 	curr_steal = get_system_steal_time();
 	delta_steal = curr_steal > sg_ctx.steal ? curr_steal - sg_ctx.steal : 0;
 	sg_ctx.steal = curr_steal;
@@ -251,7 +246,6 @@ static void steal_governor_loop(struct work_struct *work)
 		return;
 	}
 
-requeue_work:
 	schedule_delayed_work(&sg_ctx.work, sg_ctx.delay);
 }
 
-- 
2.53.0

