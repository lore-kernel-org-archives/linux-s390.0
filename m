Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797301503;
	b=G4pn0xylHqDlYsAro0eZd+wAPQExsva9ogA1DQQPChusM6stCPixhZ3Ou95yrZB8QnmS
	 GGtHY0uSFqaUFUMtAScRToE7kTl5+GE4WO31JyCti2mzGFqzt9D9R8tQAlRLcacZxDb4P
	 NK+iVGk8MzcQeLUrZqgLqMUWx6wLdGK7M1Gnm/Vd5mO6aHIbPCBbw95HSYdZZ8JXO1Ke7
	 5Af3oRrrOTwLcyUUXtDX9eZCsOqqnwMFWZbZbsZTyPI77X1rHkdTTOStTbmh83ZVRXh66
	 v9kRaG8E2bL++TkA6BR9p81fZNS6ApHsUSdOu8XjY2VFEMDk2VhGvRUJxNOfFG/sw9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301503;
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
	bh=00Q28BH674xhHtjgPj9tZWfXikBbqGeUV/+iuJUjJY0=;
	b=dLPLT8ELvI0bGRJLr9gfyfUUMQoL5pQpqaVIs3sJbOzIiAvMQ6ZQ6IDaUPaNZa/s5Anc
	 2fSaoPp48MS28xbJcgwolk64xZMcR9+RmyyGyq6dilGC2Bega6Sn7vbJaUgAJcj3BuqEo
	 rPVxuw/xTu9LPmF56o5a/wGEcEbwhCJqkk0wVu//AE37uQWu/a31EMwidq0NXqROzmxDS
	 SvW57dmbHbjkmVKI8gX+5z0EcC49spO4xV/dVr8vvfi6LeKrrVqQkhDdPa2RmQZYg825q
	 DeJ+2Hsfs+yN8DXFvmd3oyfmmBXa28xHjcSEPc43S/qzCKS6GPGuoSe+IAqIe38qxRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bzSon9kX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.36
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012036.outbound.protection.outlook.com [40.107.209.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E623C606A32F;
	Tue, 15 Dec 2026 02:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E623C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bzSon9kX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ajvRqMEpy1qyxDj1/39XtibyRpAVl3NP88iDYBkhkBJzTcpeYAh5gDg8UMj/xNNbJtSb01sezyM21eyXJZFv7e6i8f38hp21ZQS5XKp/7BS9SK0LJYnVly4Bv/p1RoXvS4oOm8lrHW2EbYjScoXcQWe/+yCcH1JTNgZXOwYiChccZ2O/0mpj/3mcj6jEdx8hI0zEsiPXRmPtk00ZApMAJ0HfMvJHIZkoGrPXDfrdSgEZYBpdVECMDCe1n4PgPIVhiaYUFMOVBxCkuQqdXn1GOQLhMgdq4Ge54OWqJUibJ5YNB/8AyN+LB9f0WPXZH+aIVhXlKzbz3dJUttESYvW1vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=00Q28BH674xhHtjgPj9tZWfXikBbqGeUV/+iuJUjJY0=;
 b=JSoy5qofyYyyAxcZbRzzWoW1wAtpHhhGtBe93KnPUy8uAiUUWRPgp+90JZFbQbqC1ApRNmBQp68rB3FyyDzYWLDClz2RYYk/XVQlReuIWw6M4XpfZ2Ue+khXPdH779mCE1NV8moq35/3xObVIvqz8dc6wsHJFP1S/3KgTFj9iPbStvh7M8XnxIqUgILbDEUnWOfv+hys8HAOt+4L+4TS49Mp0amrPo1na2wQx84XbcSwIhXz7ZR80z2rZLuzndcXwkxxRZ0Y69gQv52mb3rH7qVBLl24+bg9d76+SORNWetCKrhndYQ/2dJxgv142jf9wejGmZjyM3PV9RYrMC6sAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=00Q28BH674xhHtjgPj9tZWfXikBbqGeUV/+iuJUjJY0=;
 b=bzSon9kXs/erLBpBjf9Va+k++2Jeh3E+dON+CXPt9gXKq+gsT/q5qTEPOe+4HVIJqbtWqG+IMufQmwIMXNJAaIl5rTXXfK7ITLdWTzjidp1pqc3dII5hnsGzGLHblMawHzj7Zp6d6a3d/qhP2R4d0A5Wo9U6Tw9JWoeiN7oBlCRGreybAc3lDh0UPRcmL1zpSW69C1C6aHYLHNnPWNgVK2oitON3YOGOrr2CTeGAGnSHFx+FSlAhiEEMCcFlLFZb+lr35Vg/mX+JHFPIKNbp3NVsl+sDft2RJ7Cv0UPy4mDSdHx2WbtUVZDfYgx2V2FFS8ZF1ZMFGJ8KIcIplosZwQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by SJ2PR12MB9005.namprd12.prod.outlook.com (2603:10b6:a03:53d::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 02:24:55 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 02:24:55 +0000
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
Subject: [PATCH v2 2/6] sched: restore preferred CPUs when hotplug removes the last one
Date: Mon, 14 Dec 2026 21:24:44 -0500
Message-ID: <20261215022449.1757605-3-ynorov@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215022449.1757605-1-ynorov@nvidia.com>
References: <20261215022449.1757605-1-ynorov@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LV3P221CA0029.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:408:2c2::9) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 5c266f22-4ce0-425b-4d1d-08df5a529b57
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|10070799003|7416014|376014|22082099003|18002099003|10067099003|261021121427099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	pzr+//ugtOToHgpODLaygmkmGkmje4Gul4UVt8A9smX64DXD1TDt8Z7wjlrTcPvS9IWdx93f61VVCm8xUvCi0pXxY7AqJTKPq95nmsDAiMAqUz2LJTIj/gblTHY58oMZN7aJrBExB35oUEu7N83/9MxYUX7FBX/ZGxEs01SoByzb390Pd1G7NE2I13PlBZmclt5EkEbXO1zLfu6Wd+SUVmSWwSGr4ugAPnFt1p3q05l0/w4OhPRJN0H2MQkjbKCg67Wz3KlszMnf/N9aWUdt8m2axttuxDDWZd5x1XKAbE2VKmRrqY+tLr3FAecfb4NJHPjfH9j8MOZQ+0Jcm8cXeFOnDl08xCzSJTNRdthj43D5cKpwg8zukwPqHrZpAgqVUVERWNYaBzYXFFg5f20ILTPZv1RyBJnr/0Gok2+ahgSAQLISORkFXVwwUbi+sH84tFAmZ3xGNWWvlmPj3unobu6crUL8wswfp3lOL0+rorKwBnOFenJrU5ViYV4FNFPD64fr1loXP3O1e6IH6c8z3DJ6wgHhzwS9XpjEJ99mJzi018rOG3cp2EGVgF0DSNVgaaAn2LQY4LgiPojZB6ZlgvospSVHiopQYydZYcfwGxWsQgF/z6TyJHkYCyY0Ota5qvCnuvOY/A8zK3lD4I2a3y1uBRBXzZvCBR80tgA+TU4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(10070799003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IZKSi6HIwbhRO118hefsYdc8bBTNS07LJBWgNcN3Xtz/ADDvBT4hbZ1JzgB3?=
 =?us-ascii?Q?nsXWCJKH83xKFfa/xsa0tBWznHIXE6OOKlqk9LDbBVZvPayyrqqbDXa1CdLR?=
 =?us-ascii?Q?tYEB1dUgGZZD7/mGRc6EkNsM2dFVD82ratBLeeUxg713GnoMw8RB4cNK7Dha?=
 =?us-ascii?Q?ViXI9DrLNTBah/aesHAJiLnJP63B0WcKOTPkdLsk8c7j1h5gK4JAjrzCr151?=
 =?us-ascii?Q?9u6hh0WG3IYOwCIUlLu7w0Oui6OEMa3Ww+1snuB91Ou5V4zoShrEX4zko+D3?=
 =?us-ascii?Q?BTe3U6QJmtjG49xd+0vrnfzagvTQ+FnSOOxaTx59V+l7holIsZoN1QPpcg8y?=
 =?us-ascii?Q?8viF0Ux05QQUoUSbMz36CTH6qjCNFgfHh/yjKBXVs5WSjc6XqWc6IQ6FjRxJ?=
 =?us-ascii?Q?A82K4alfgkMdNo3tTHxWdl79PBEeXkyjvjdxaqY0hdt11qsTIu7wRMyjtJAS?=
 =?us-ascii?Q?Hl6LuU9MRlmWL8ciFqWWp/lnk//E2d9C1CM9HP1b2OilIbb2Lza+QCx3+92f?=
 =?us-ascii?Q?TNm6Hhml0qbhioFIbyKdmXlLkWzpwPiLySt8rfnKncaYE3ncBoURy8od9fM8?=
 =?us-ascii?Q?/fa1FuLjD8ewQl+Hq6UxdR3e/aGMe9r3qau6Jtbuh6KW1EQHngIqIJOJGS6L?=
 =?us-ascii?Q?yCGz3k7lqm5ivFWMUxzo27F5BTtZbdBx+aNjSWn0nmlVvtx23q1+hmcxUQ5m?=
 =?us-ascii?Q?AEyVb+Tm7QXduFTna6Ps2Ksk7CjyU2f9T5ZzJq2qNXsj296QIGEwrvZaQusS?=
 =?us-ascii?Q?2g2foljQqXSo9FOm6rvElsFMwhG+9SWFJWX2qUvsD+9m6jc25q4MSujO04e8?=
 =?us-ascii?Q?E2e6wIkEJVN4HODWghO3dPhvEoxD5QYYmdTGqaaUNyA80lFQsLV6LdfE/l5O?=
 =?us-ascii?Q?zZ0I4kDYvrzP3WfnALi7q4QgvUwjUDcz/xbrwv2jDzC26k2gVOWspvF2ac9S?=
 =?us-ascii?Q?Wx+UGBFABUxoof4MN9a4I3qnwlmrJssC5aw37GHZGrlJFwW0EYnvomdpByTm?=
 =?us-ascii?Q?3GpqJCd86RfvErPAh8VyOj5bWuD0JL0Hxx3Ebe5kUY2e5Z99scjWeOZzjSD/?=
 =?us-ascii?Q?BnmQgII1l6jSObZNbJJ/8QSWIuQ90l8LW8PeEJk+hLrI3MBOlGmd2S52P/ct?=
 =?us-ascii?Q?VbJY+NhmRTgVFzMAtMwbbtxVLZgElrl4B+nH9HzGdparKDQ5aFduYB8XWCd2?=
 =?us-ascii?Q?8ds4fMK2e1euJWjeShGmRN/XtDSyYn+C+NmcehyM2YwlQVEqFx/uQg5IcKK/?=
 =?us-ascii?Q?L5tluoa16e8a+/XY8xy9qfC9Wrx7KO4D5SBsf9ch+rLatf0BzXIgjvP2SJ7E?=
 =?us-ascii?Q?30dA1AhSMWrazFRIx3wCT5w32WnA8Ff7fxvUbaBX/n8awlWZbdhKWWMh9MnD?=
 =?us-ascii?Q?dcFokE6WayXPMHB4dpyO8xf/mwgZCA7zbh/NaBu3m+I9nD7JpPB5DaKrcReA?=
 =?us-ascii?Q?I884n4IpWTN3YFGWifqCevfIaB8tg2J0dDP3q2N5is/l+67X9D3QQ8DywO+L?=
 =?us-ascii?Q?TOBrGA1+xet6yWVeA878xSmJoAXxGxx6NYoZq7mrGJcTEPJQBNWIqGVivFS2?=
 =?us-ascii?Q?ORuJZLsnHi7/RUm7QKhs4OddBtMilxbOJffRgGMyGy8cIHx3EQYRpZUbDlek?=
 =?us-ascii?Q?9I/5VC2sPnsrmGCRdKRpibBbKDe3FvOVoLaiRAiiT8T76zYiFMt7VXnjp6gm?=
 =?us-ascii?Q?QE1S3VT044OWfssJyP68vYrgW26C6uDcfZLpCTcQ2ckg8ecJgdcuun8P/OF6?=
 =?us-ascii?Q?B1JDdhWs1SpkP1S+BB2DYaWOPEoVrM7yQD+SdiZAxm0E423EPu4b?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c266f22-4ce0-425b-4d1d-08df5a529b57
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 02:24:55.1286
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ly+hB9yTFaJ9575HwknTKpb9oKTl0IvXEn9RvUx9olO0Jtz2wuZiPiNy7jFG8ZqB2FlCTtGJsBWVxRJIFvjjYw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9005

Offlining the last preferred CPU leaves cpu_preferred_mask empty. Normal
fair load balancing stops, potentially leaving CPUs idle while having
queued tasks.

Currently, steal governor is the only module that may modify the mask,
so it takes care of it by resetting the mask to mirror the active cpumask.

The design allows alternative preferred cpumask managers; relying on
loadable modules to maintain consistency of the core data structure
is not worthwhile in general.

Restore all remaining active CPUs as preferred in sched_cpu_deactivate()
path, without relying on the steal governor to recover.

Fixes: 4ee29b029058 ("sched/fair: Load balance only among preferred CPUs")
Signed-off-by: Yury Norov <ynorov@nvidia.com>
---
 kernel/sched/core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 175b52a7ea79..1929be229e6c 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -8723,6 +8723,14 @@ int sched_cpu_deactivate(unsigned int cpu)
 
 	set_cpu_active(cpu, false);
 
+#ifdef CONFIG_PREFERRED_CPU
+	if (cpumask_empty(cpu_preferred_mask)) {
+		reset_preferred_cpumask();
+		pr_notice("sched: last preferred CPU%u offlined; make all active CPUs preferred\n",
+			  cpu);
+	}
+#endif
+
 	/*
 	 * From this point forward, this CPU will refuse to run any task that
 	 * is not: migrate_disable() or KTHREAD_IS_PER_CPU, and will actively
-- 
2.53.0

