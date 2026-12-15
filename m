Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797301502;
	b=FyHvNKUSnl0URUH2Iu9wTG9lDbKxf+GcSskkdp5fXyfmwBtk2ySO8KfAV7DEYy/kYV9e
	 mZpbNTmaSFA0wZRTJwAnxEj420pkMgdnRy1Jrgy19cMgDasdar9NI8ruX+5Y90Iff/64J
	 bh0UErWlPHLsay87YfKCR14zSPs0ua/AacKnGr1tH99jUKXELEIOXVK5jNkqu9r/24Mb0
	 6WhmE0kKqA9I9b+8S52dol+85MDyoa4ufXjM13gba+1cNYv+uyeia2EumGEc+WKL6qD/+
	 L/B7Cdk5WhUBNZWhqmKLMe+BnqGUgMYWWNpqAlDgT9FEXJvRhsHenCAqCH7SRz3jxuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301502;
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
	bh=KLuMY+gV5tacDXUbFNjme4Fe7laXcFmP0Ml4MD9rVSk=;
	b=RLDN8UwpwGenJPpJUZUrq6oda2jM/MgYitlaXk3696XkM5CcsRWN0f48A0ifE+adXA7E
	 Oov/eGX7VqgJOQQAbmayQ6uHNu2dzmnuVWWy3IgCBrBrDQnJowDKxrYtNNAXHIN365ztH
	 lVrLDQil14S1XOIRjkhUVDf0n2y16No06ukzj+YHvWBl6X7E1UnqhxSPgJOeyW7Y4oYN4
	 DDGyxAk8LgiGxbzHPdRX7kg8gBlVsNEHc63jq0LwwsbpasNyG5MLqoEK4DoKeXfOgH4RS
	 pBorNXjfi1P2bQDHMOfIdHKRuyu9SDD8FZLFZ0WnOpHv+2uEwEbLK7MFCqVMj67WUXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pkwbRV0a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.36
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012036.outbound.protection.outlook.com [40.107.209.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBB4606A326;
	Tue, 15 Dec 2026 02:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FBB4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pkwbRV0a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zbd4Ey5qsnfhfv6qRzNoG/Gf4wmleCf6qyjn/hhXrNPce1ZV9VGw3BEfKcNyNsvfcw+VJPi6fQh7MmtTeQgulYEYuJjiYjdbm0D/Q+2f34WO0j5qyH6s4/rioifHk34OV0ZqoN2bnxyIr7uGAZ2lQKUSBRTN+Epwoeay3mIbRsffLVpbaGEDuyCN6GgGnswJOi2kPhDlZ2YMen8kKi5zz4WdsQnTXQvqEk0qIv2a9EkjjBTaiwLLGhDDdH6J3xi1lFSLdV+f1UyFOw5a4/MzoiLw8lHZ09khZlDZn6zSwKWILOW28nzXsFCN72oHL3hJglv8fXY8lkbldtocckGuow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KLuMY+gV5tacDXUbFNjme4Fe7laXcFmP0Ml4MD9rVSk=;
 b=xH1wcTypJCDr+FLBZ7XmCg7Uly5WqQ+/cA5BrCSyECc1jqzQoIyvHNFEEz/nGGAMTWG4C4VidKo2cc7THMgYN+j7ojWBb4bG1J4Pj/eUK1V3bIzaiVpMnAr06ZqX/ANGfUgOEUp8MjjvmPlt/KRfU2K5mOaXHc0+ObRGdUUf1+iBsUDFkI0yMgwD8dGcF3EZj8iN9JhovjWHOkpKncDDrfN0rG7hwIc55vAB5d7SjxomEtenmLHs8Gluq/See+HtzOoVR3SA/7961Fekt0KzSG/ja/nKqV/lGwo/MBeyhugK97P15jNHIjAQdRJ0uCSdNByOEtYc4QKrSye/9dtixQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KLuMY+gV5tacDXUbFNjme4Fe7laXcFmP0Ml4MD9rVSk=;
 b=pkwbRV0a84ipLO/OROqS6sHX/gzXiRozfv5NyX9GZAMVtaQUPvmDfQkOmSgSdBZgM2fgYQztiUXayPM+1syRfNBXnGsQqeaKCn6VWVYWurNeurGhL9oey9KJ3/Hos0hplrm7XGhDMQadDGMPONmqIs6077+QNRZpJsAlZjJrJ3x9qVUy7qF6cWCTre32nj6MZKBTignY5rIX3tkbVMRGEsZ8Aww4Rt/Lm+2W2jSeP6DrIwM9HzijvbAjvrJ8f9WPfAk/m4dIBz4uTiB3F0rkV5IA4zeUfySt+I1qFcLPq/k2yGZo45+6LDTy8+CtkaMtkjXW2dRLj3hwDmjL0ZK6gQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by SJ2PR12MB9005.namprd12.prod.outlook.com (2603:10b6:a03:53d::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 02:24:53 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 02:24:53 +0000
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
Subject: [PATCH v2 1/6] cpumask: add reset_preferred_cpumask() helper
Date: Mon, 14 Dec 2026 21:24:43 -0500
Message-ID: <20261215022449.1757605-2-ynorov@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215022449.1757605-1-ynorov@nvidia.com>
References: <20261215022449.1757605-1-ynorov@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LV3P221CA0028.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:408:2c2::18) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 3fbc6df7-2896-4b22-8b4a-08df5a529a4d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|10070799003|7416014|376014|22082099003|18002099003|10067099003|261021121427099003|261022075727099003|261026140227099003|261028144727099003|261021123027099003|261026121527099003|261022105027099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	S2DhWQSk1OW2Ws9PvvJ8sCJihxO+eRNXJQy5jPcBQ+ybKvugg7nfuuME19scmLIXqJ7SAeLCDK2C6dmox7ycIMg3o1/rVaf9qSq2ZSYLEbChFQDYtmFuuh6Q+aoDcZ9100CGMUhNwSIsSztsZt/fh4pIAYwW1v+QqyHROjno7Hl9ftghUBJUhsVzThqwFj7nEuTx6UT3QrXBXP/s+n+JUSbY+DOI06VjKwa3wo2GKoRJxZuRJRO023oWDLZIVXj8oSyVKCdYAefUIYTZVb9bvNd3suyt7Je8Mv5XsjEprvfYvEPzGfwICv6rPXIWCYO4UF/n1ka1BoziI+vG+CdghkbKDuzDcJx5tBZFwV2wSPtmF7Z/3KJtUSgu84ceotwikGcIK9LM5ShbQEDsCi4vIFhTcyZbJ/hJjtRNW0b+NMjBUnWJFfZB4z9ypUUwbC96SnbVWZUNUPF9REONE1LBsQcMk/HMA8/5n918AmuYFNIbAcg4gYvtlYKFPdxXYl9/5kA4GawR6h6Ch8PKuBKETOfvOVWBpM8uK6Zs4pvwJ1RE87yJC99VGNd2msSH4IZkJluwkXpI/jnYkc/HnA48elhE3ko1mrqdw7yWboKf0M1dAxvYq2zSchIQ06niFk2+KxjfVJfgMzTZqz5Xy4Dl2nV/D0CGD1SHA2PLZpWQdCo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(10070799003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261022105027099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?T6gKlFKs1TYzCncuJ/heLo5GHB49YMxgQM3rPhJmyZL/0rroigewNbr7IHNm?=
 =?us-ascii?Q?6/1z60vwxIj1t1PYfB/76fCLQrr/pkLlNnJaSg+NlSJPzcx82gr6b0N7I/EE?=
 =?us-ascii?Q?h5wj9boPI+4LAJG3yyGh2y/068lE/LAQjH8Tuv+3TqDGO0ivy6eTT08i1vW7?=
 =?us-ascii?Q?DyPtwA9wCOB/9Qx9I6mNrZaW4LQLPUyQNtwK1+TEUiIY3UMp22T/EoPUi7EQ?=
 =?us-ascii?Q?OMF12bwsIPtjV8JPx1+WlDOgzh8DOO4hwY8UYNrYPGB4VJKliIrQe3EVu/pv?=
 =?us-ascii?Q?uwcIOXNV9Wa1/s7ricL5CRlwS8VWQOcPkDgPNoDIPgFjw31b0M1NK7dIzDlh?=
 =?us-ascii?Q?tHaUuaV3OejIq248rgQaf9OqSOeuudo35HwpwwucSiXOmvB8PbNv4Ey1u+yR?=
 =?us-ascii?Q?F8ybwgzwH9Mx5zXAL4CC6eybVdVeiZoWGtsSDIUdswQd8oBpHgZ3jzp0Eaou?=
 =?us-ascii?Q?1yZUze7MSe3w+XJJwsv4IvdVmGKD8pBol45X8jdyqI1URqLRqQCpxZrfZV6D?=
 =?us-ascii?Q?OlINg1AbxN5KhPVcgWvSTDI55y8Dtl1reXxxof7qtzc7kvJR5OzENnJQt0en?=
 =?us-ascii?Q?avW57ZPms4AHYDG1J6rHna16Ms4ZEe1zvpOdSai8tmy/VPycQeF9YJuTIRIa?=
 =?us-ascii?Q?BavCXSPGx/g4NrzXR44sWPJ5KxhaR0p1rFBADTcuHKO/N6vO+RahmAThlqHi?=
 =?us-ascii?Q?kiTiR8oz2lkjt0Gp4NC8BM/ErsGDUd/sfaC3OXs2ruD/EaRyvMXwCJg3zktM?=
 =?us-ascii?Q?cVmSzmw3RHlDP0xwqW2nJICHU5mvn+A0Ij1pSYIRFFCoLI3V2i7B6uO+BbxS?=
 =?us-ascii?Q?vdOd4s+qFCz4trE/uDyAyk02jstqvloGqnY2eejprW6mZ4rdXljoFC3CXa2K?=
 =?us-ascii?Q?bE76W9YTzdEVXLXDZgECzRrAbHtkkEy4UnGf9HNQ73sGH11ss2ulC1cMJkp9?=
 =?us-ascii?Q?YXzwMdgxBIfyVdzy7tQ6He7aTu0L2nnXBQ7tgJ5R+xnuT7dYRKhChr2UywDD?=
 =?us-ascii?Q?6W86Fjpq0tL6DKTdKhhA6J9wSlgx1gQtMKLsX3/PwA5Jo7+68dKyJ0zVU967?=
 =?us-ascii?Q?Kw9fXHkX/26DrgOu3CF0/H1pNGa9D2PU+v5xYlnzH6tw9ff3YPLwDZ0qmmxT?=
 =?us-ascii?Q?wNe4/8u9ZzYZFKWFAWzWhR/4j6hw3f+Mqgx/VbagS43pblD2jEntyRrWpwXN?=
 =?us-ascii?Q?N7iOkvqZwjoZPTISphhdtfpidruUy+rEFHp1fW8E8x+rI/aMAWxGWEDAVWi/?=
 =?us-ascii?Q?WaWrFlUZwkad/j6BcRYY3o05yPMUqL+UjRkXyEOTF0eQrh+X/iHyWxGaFidV?=
 =?us-ascii?Q?3mE/84CYXeA87bMODZI7u/FI7nGUQnz+82CKSD4HlV2Q3DQijksQJWqG0zrD?=
 =?us-ascii?Q?xtKa7djHL3KsteEdTE3RlvW9X7YpXBcDI9NVnExLk7jwdaUU0ezBsrEWUJX8?=
 =?us-ascii?Q?sMSD19QA3TuHbvwhcphw1qQvA5fxPbfb6vb60Wff10SxPqsYJHfzLcFLMtBG?=
 =?us-ascii?Q?hNn5zMEdTNt8BTqN6WKnS2x4G/7i7d3iVlIqVuaHEmvOYAskuLdU6GMfwTrI?=
 =?us-ascii?Q?77OuuDspurD0U6bBq0l/ntXgQh7UtWVkMs9E5ukCiOgMui6RsdpVJAT2GUAN?=
 =?us-ascii?Q?csg96nNVppruxxs7baU4tCCDln1YfsTM3lUv5RCqm/kvZ4iYcuj2A8yicuEp?=
 =?us-ascii?Q?uxj9nciyoAtwShVvPgPrXtUQnU5E+AHxWZfM2AGIRLrDvzwN/bG8HB0XHM4v?=
 =?us-ascii?Q?Ub+HB5NsMsRg7QB3ZP8j1rNoP6Zrjx3dXBB/DXCDKylEWRaPFHmT?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fbc6df7-2896-4b22-8b4a-08df5a529a4d
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 02:24:53.4250
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yw957zCqz+uDu90dMmr5MEvsxRoi2s7oXWlw06Sq/QnKAqFlN9zhu8zmHYXaBHtPP5hu7b1pv55vkaKtkL4Otw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9005

The scheduler needs to restore the preferred CPU mask when CPU hotplug
removes the last preferred CPU. Move the steal governor's reset helper
into cpumask.h so the scheduler can use it in the following patch.

Rename it to reset_preferred_cpumask() and copy cpu_active_mask directly
to restore all active CPUs as preferred.

Signed-off-by: Yury Norov <ynorov@nvidia.com>
---
 drivers/virt/steal_governor.c | 16 +++++-----------
 include/linux/cpumask.h       | 13 +++++++++++++
 2 files changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/virt/steal_governor.c b/drivers/virt/steal_governor.c
index 81e5089ba824..99bebd3dee8c 100644
--- a/drivers/virt/steal_governor.c
+++ b/drivers/virt/steal_governor.c
@@ -50,15 +50,6 @@ static struct steal_governor sg_ctx = {
 	.low_threshold	=	200,	/* 2% */
 };
 
-static void restore_preferred_to_active(void)
-{
-	int cpu;
-
-	guard(cpus_read_lock)();
-	for_each_cpu(cpu, cpu_active_mask)
-		set_cpu_preferred(cpu, true);
-}
-
 static int param_set_interval_ms(const char *val, const struct kernel_param *kp)
 {
 	unsigned int interval;
@@ -252,7 +243,9 @@ static void steal_governor_loop(struct work_struct *work)
 	 * module restores to active if CPU hotplug breaks those assumptions.
 	 */
 	if (!preferred_cpus_valid()) {
-		restore_preferred_to_active();
+		guard(cpus_read_lock)();
+
+		reset_preferred_cpumask();
 		return;
 	}
 
@@ -288,7 +281,8 @@ static int __init steal_governor_init(void)
 static void __exit steal_governor_exit(void)
 {
 	disable_delayed_work_sync(&sg_ctx.work);
-	restore_preferred_to_active();
+	guard(cpus_read_lock)();
+	reset_preferred_cpumask();
 	pr_info("disabled\n");
 }
 
diff --git a/include/linux/cpumask.h b/include/linux/cpumask.h
index bf89bb3f30f6..b13d099474bc 100644
--- a/include/linux/cpumask.h
+++ b/include/linux/cpumask.h
@@ -1195,6 +1195,19 @@ void init_cpu_possible(const struct cpumask *src);
 #define set_cpu_preferred(cpu, preferred) do { } while (0)
 #endif
 
+/**
+ * reset_preferred_cpumask - reset preferred CPUs to the active mask.
+ *
+ * Callers must serialize against CPU hotplug and other preferred cpumask
+ * writers.
+ */
+static inline void reset_preferred_cpumask(void)
+{
+#ifdef CONFIG_PREFERRED_CPU
+	cpumask_copy(&__cpu_preferred_mask, cpu_active_mask);
+#endif
+}
+
 void set_cpu_online(unsigned int cpu, bool online);
 void set_cpu_possible(unsigned int cpu, bool possible);
 
-- 
2.53.0

