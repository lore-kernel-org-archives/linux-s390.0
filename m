Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798498297;
	b=zBuOk1pf6MQfJjowI+P5y/fInzPm+rt2Ays13dp+O0qwFBDyJ8vOY4LCotf3VP1+Z32m
	 yK5h1yT9gPWvfUcelZfn+i2I5S5wWs1PDM0WzS9p6yemREr8taAbOvVxSgrhGnErtBGV/
	 PXhOeOn4SEI/1vHFQncUCudzp4IJA7dnTp4ET9Gq56B9JsguCQcHk+TqOEJAqqQ5iq92p
	 duH2aB/anFVmx2EW8WAULsJCcfOztSCoSstqiIM9C4SACvLl20TbkqaLJ5JF6fUHZE01f
	 A85x0TZ5l2KX+fja3jdui5Y2i6eJOAQYdM68U3GJx66eMwxckYrdILXp8ZVC8twwAQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498297;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=H71XDByNuVJIYUDSb1j9KKnQug2FPhaJlOdJrLHNorA=;
	b=Kk819wnOGlyuksQ8x7FYA33PImC3FxfJKZPaKeu3MNI81Gk2q9sT7jENvHvWFGZpvhww
	 xlDIAiWB+RntNBFyTY4cC9otizCvxLDCjhJsP0XTA7aVXyICfWb5Cm2WofOvlvNYwanMy
	 I+ZKAZyQJ4jmRVVN4aELOkOwbAkhkSH1wGErTwRW2plPjPgdqb1wl7uWG9DZe8TZ8fnHa
	 mCI0L+vkPZdagyBSdV+9ukK1dQSXz8aBq/8F3My8Kt4vF5uYu9g0sN/mIaGyHIPSrqxRi
	 9nEMT9TtzMUoJJaN+J2NDg8srBRmOpi39k/Ydk8J1XE+HmeLPmVTRQfiwIr+gADKbDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NsDRlO7O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.16
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013016.outbound.protection.outlook.com [40.93.196.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD34606A31F;
	Mon, 28 Dec 2026 22:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NsDRlO7O
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BrGvykl60ysIPKfqiEl6IlWqT/9nzMtMulegmVJnIvexdXroPYVToPj0yybqs8zhMocrqCnl+y6v1FPvsWpbl1dCDSKBbwilKkCQHDsek0QkGOvKpxALAXJFw2jYZNADZpuwQltxxHf88YQCCAAgwzHKPxID5PaB9Km78wgMQffRN0yors0xcRkxiWogCFPSVxu5LKFB3E1KmuZRag4U9RYsrbXT67HvFpp5jZAJ5cnj/O3I9QGaEOBcR1JOkAW6rEhoKitLQ0ZTm2FJaauAE9ARNqBSrK/U0XwdiODkRnrHhfDNpt4mkoZJCd7GvR2dVzy21NUIXWNWvbXWLltDww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H71XDByNuVJIYUDSb1j9KKnQug2FPhaJlOdJrLHNorA=;
 b=qwsOXQviMCyJ9mFf864XQ9y1qptQ6HeHIwu8Pc8ki48AGt/xVLZyhFgf8jVkwu/ywUpQ8zatkW+gt0nV0RKEXvpftOGpw8539lvWFfbORLxxOxoR5OtuCB2cyp20KubmgaT4sPYargOt2aUcHRA8+27nhUwuJvMaZgZVyn2nKTIRvoEJOf7vu2Fj+LoWP2NalZ17fpc4JwPkVk2/M8SZk3RQbu2WOr0cPTijfPZ7BkPMiX09CAGCGbLLrFfXJOw+mdcXIeY/9blmOen7IyRZbWdaH3fe4B9ScI444e/x+ec/GMpQzLmucBEca2/FhkOERLiAZUw7v4+1nTe9hCx/WA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H71XDByNuVJIYUDSb1j9KKnQug2FPhaJlOdJrLHNorA=;
 b=NsDRlO7OkQ3tTeQYSrMn5M256C9/CEAs4i6Izh1X8o/YwVbB0nziJQb+DEiyGY/NTFl1NnMnRuPr2onhdNulP1pDsraHRARt/lzCZ+jUyg3ot5JlawmlUIAjLopv0JVNvJKWTMAiUFWyZlP6d4ur4vtFGenx9I3FX9mn2ICmVjgIBjNAHAaByW8/yej668+fCg/Y2kaEIUmAjQud+1SenaicRVIDTHTWDSDTx5vunbUIk62Ee6cdaiBq1co0G8A2pDS+K3folK3w4+DQFDbvCOhLbNoJN+8y0JytAOmB3S3VzyhaEkB4jJicc07zETAvJ/5KDCcFkMM0GK2lnKuvDg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5705.namprd12.prod.outlook.com (2603:10b6:208:384::5)
 by DM4PR12MB6181.namprd12.prod.outlook.com (2603:10b6:8:a9::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 22:51:29 +0000
Received: from BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4]) by BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4%7]) with mapi id 15.21.0755.011; Mon, 28 Dec 2026
 22:51:29 +0000
Date: Mon, 28 Dec 2026 17:51:28 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yury Norov <yury.norov@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrea Righi <arighi@nvidia.com>, Ben Segall <bsegall@google.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Ilya Leoshkevich <iii@linux.ibm.com>,
	Johan Hovold <johan@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Maxim Kuvyrkov <maxim.kuvyrkov@grdncc.com>,
	Mel Gorman <mgorman@suse.de>, Mete Durlu <meted@linux.ibm.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sven Schnelle <svens@linux.ibm.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vasily Gorbik <gor@linux.ibm.com>, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, driver-core@lists.linux.dev,
	linux-s390@vger.kernel.org, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] virt: steal_governor: restart sampling
 immediately after CPU hotplug
Message-ID: <azLn8ENJCuRPPp-U@yury>
References: <20261215022449.1757605-1-ynorov@nvidia.com>
 <20261215022449.1757605-6-ynorov@nvidia.com>
 <b6c3d9e4-7976-4916-83c7-a76959319c00@linux.ibm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b6c3d9e4-7976-4916-83c7-a76959319c00@linux.ibm.com>
X-ClientProxiedBy: LV3P220CA0007.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:408:234::29) To BL1PR12MB5705.namprd12.prod.outlook.com
 (2603:10b6:208:384::5)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5705:EE_|DM4PR12MB6181:EE_
X-MS-Office365-Filtering-Correlation-Id: 6741912e-960c-4144-b92f-08df65351c55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|10070799003|376014|7416014|366016|23010399003|1800799024|11063799006|4143699003|56012099006|6133799003|18002099003|22082099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IhK5jOxq1vx9X3hetELvvJ8psp7wVpOitBjdYJhO+f7W/l8l1R7KEV2EHC1oNMos3mov1fbKp3u6xfF5e2P7oloJFGOElk2Upcnm1bUJItFqBLZFLPoBCRIHX0l9wC2SwIqQCdlbFwHoqqBstjiQPW/sEo9wdP//IEcxSW8svR34Bu/+YIlwoEacl2pd15hUzQNWxofzKR1cjMxBFOS6QTuq6ESUuZusttSdgeFrlaa+86U9dWsuXMhMV830FrFoH5CebLwc8TmBeI+QC7IFY39a0UH/IiwptweGfhvoN9GZ6iRvLUcG+P7HzBlOLNuFUlPpuN/OtGFn8ulR0sEUyz0zEnxEl2O3Ajtux7QR4aKwSyjwpLgFGdooPOPv9vPtiXto6sa3J/dC14GgeRpj5BKPXoByQQvD+y1NYNVAdFETJk7HR+k5Qo1BDGmwZtBsWobj2YW1lShwEo8WthxK2AaHR27MqHUkydZy9xKHx7xv63J9dzR5yuiM476CiVVAB73EN6Xriw1hRTIb8XVF47YikEhYnGWTjItN+d76IaXlYnSRivN6XjigpVlg6uGG6oJ7bbQltBHxot1m9teyElxJ6cjm6TABLd/YGyy8HX5GmyIVw5kmRAClzmLXzvcXjF6+Ronnw7OMiTVa2Leuf7RQBeA+ipp8i2NxvUXX3W4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5705.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(10070799003)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(6133799003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?iRbpwicII3ggvFdjRSWCCOlqfNNI3kW1scpYgb1Pkbj5w8ymxwBi2ptgyRG9?=
 =?us-ascii?Q?Zx4qSvRMbhVXyI2lRd3KE5UteLQdmkKmFro6ilrOIHzQGcXTdOWflyDxIpa6?=
 =?us-ascii?Q?U/uES9Bmm67ccLcgz/zZhCZWOhUI+jXg68FQA4zYmFHbwEflxdDvyDKeumyo?=
 =?us-ascii?Q?u76w9LUhX8Dp4xjl/neCmp6XbsMxmlzVDs3ueqR2FEcK0AfV9ysu5FcllrOU?=
 =?us-ascii?Q?gpns2NcZfk+5xaAPeVW96LejnyrC5DYtQSZSh2ox70mw5WODPE0ED1M5BaTp?=
 =?us-ascii?Q?dZU1vgmGJAKgd2jDgbMU6MkgBrMOTkbSgOerX7COtr8CAb5USA4da6485mUL?=
 =?us-ascii?Q?++DCgT+kKwNrdo1LzNx42+OgsDf3iwQFyL22to6WNtmUENmMg9WW+H/s8SYd?=
 =?us-ascii?Q?v4NTY39lEzBdZACwEoxT0DNQJtNCIC1/1pA7d9fKMmv7MwJUo7z/9/htPoOy?=
 =?us-ascii?Q?T7kNZPQCkWcVgkJdoAeiOIvvVKjFIKTDKOu4BkLPIC32t45/L6G5vh32YpDp?=
 =?us-ascii?Q?6tplZPHyioEEiQwXpkedHW2Lko8oRI2KhNi5DKO/eSZ894+6tqPqbzhw+zQz?=
 =?us-ascii?Q?cOcJRNc+H6F1IKh/m8bPiEEz3bOaEvbFyfocAAZ5Sps061wYS24Nc92y+Qjw?=
 =?us-ascii?Q?gMN2X/R5efdimTcR7fHCSIOZonfLPGENe0LkQyODpZVToQe6bhrTi4olzbn2?=
 =?us-ascii?Q?2WGv5Tz0RKcGoOq7YzWvk4yrEapUygR54IsMTojGB4/UvNt2/BoxAbaPjTk2?=
 =?us-ascii?Q?ddhA2EEGYTr0HFamFhAdg1ml3KTO/Pd5Phc5PsTV3XF09/x/uUn4xhhGxAVM?=
 =?us-ascii?Q?aP8ZUwSnQgqLR3JiN3mfqIjuo82/+dV5TX1MvQgCrmiobLk5tX1GfvCEai6P?=
 =?us-ascii?Q?IuJuGJf84Ndy3nm3i7nVbcJq/lF/s8/FypxKE+++CVwKKlHTOLIrJQIVol88?=
 =?us-ascii?Q?albc0bXNEucTCj2cDmooo16dVBSJPCtwlQNfMRPPnwEaJjjPDfxOfAjPCuvl?=
 =?us-ascii?Q?j1gkmUWetVHE7TfOhOb9et0cffHxIgcGjzI+OndIXETB213aCcTjGU4qjJrE?=
 =?us-ascii?Q?/KIhOVgeuWTIyavDuLtCG1z9RYTi7e1LcnQyVx3oEe+D8W3bbGLwTfvBHCiZ?=
 =?us-ascii?Q?i6SrhbGuooaXHdniH4Qig+2P1mx5K0Rku8zT5v9KO7iBzINGcsPxlTX6FzRb?=
 =?us-ascii?Q?FO0JJcqBAMlPCmcCfWYyoSDBLrhMAyvahmr6Mstrb2P/05v6LG8WCPedd6wx?=
 =?us-ascii?Q?R7EEb/ixCSTLn0oKVvQHd/7wvUh0qUGBqMcnvTXbvzDXAnSGlIijvmTj8eQ2?=
 =?us-ascii?Q?lKgx0WcQl2qOKUw24id/p1jZC/P6Cl0tLAMMmC2rPvs05RDXcsoYNm0hdglY?=
 =?us-ascii?Q?FpejNRWzS1Hd2XWV769iTHkm5GgAqX04k5E+ZCIhnN0W09AuT1gBUnof+mb6?=
 =?us-ascii?Q?lFO98pKwvsw5ymnv+RIhHD50V8dhVO8eDL4d7wULTx48FpTRKijwV7i5moEk?=
 =?us-ascii?Q?IMeyrXuLYJcDtVSRTh0kY90DVy+H1k60H+YrvLK0VNo39PdXJeKSGw6tyPYf?=
 =?us-ascii?Q?AdU5c7mv0dZ2tUOl3mKCqxPk3w0MxnzDJCfeB1hDGemuCY9AVs1e5VXqbZTT?=
 =?us-ascii?Q?FuoUUoYVouY52sTUaIR9X+JtjSTu2nHfsyvJ2zOEyu5HTdoI2P8Yo1/g4IIn?=
 =?us-ascii?Q?jxa7V8M03z3zydQhrUdBGNjZKpUbpSfg3i7xE86cE+8rTHOKsaygqJnBrI2Z?=
 =?us-ascii?Q?V+5LW0tAraFq6aKka7FR+B4CkKb0H05walBINWZ8S0CkKiIMlx1b?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6741912e-960c-4144-b92f-08df65351c55
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5705.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 22:51:29.4868
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 37OYIIDrXzJ+J2lh+xoyB5tofiMwHLjtYbrV35PRpw98HBo/ZSuhd4BshzLFME2hWqV+bY2d/b8RBsICjffSeg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6181

On Wed, Dec 16, 2026 at 07:56:18PM +0530, Shrikanth Hegde wrote:
> Hi Yury.
> 
> On 12/15/26 7:54 AM, Yury Norov wrote:
> > CPU hotplug between samples can distort the calculated steal ratio because
> > the governor divides accumulated steal time by the current active CPU
> > count, even when that count changed during the sampling interval.
> > 
> > Checking num_active_cpus() doesn't account for cases where CPUs go online
> > and offline such that the total number of active CPUs doesn't change. So,
> > implement the sampling restart on hotplug event.
> > 
> > Drop "stopping" from the error messages. The worker returns without
> > requeueing itself, but a later CPU hotplug event can queue it again
> > and restart sampling.
> > 
> > On my VM with four or eight vCPUs, steal normally hovers around 3%.
> > Offlining half the vCPUs repeatedly triggered the governor.
> > 
> > For example, assume a constant 3% steal rate on each CPU, with four active
> > CPUs for 900ms followed by two active CPUs for 100ms. The accumulated
> > steal time is:
> > 
> >      4 * 900ms * 3% + 2 * 100ms * 3% = 108ms + 6ms = 114ms
> > 
> > The elapsed time is 1000ms. Using the final count of two active CPUs, the
> > governor calculates:
> > 
> >      114ms / (2 * 1000ms) = 5.7%
> > 
> > This exceeds the default 5% high threshold, even though the actual steal
> > rate stayed at 3%. Using the CPU counts over the whole interval gives:
> > 
> >      114ms / (4 * 900ms + 2 * 100ms) = 3%
> > 
> > To reproduce this, pin four busy vCPUs of a QEMU/KVM guest to separate
> > host CPUs and run a competing task on each host CPU for 3.4ms every
> > 100ms. Offline two vCPUs about 850ms into a one-second sampling
> > interval.
> > 
> > The following table shows the steal ratio calculated by the original
> > governor (Current), the ratio weighted by the time each CPU was active
> > (True), and the first complete sample after hotplug with the fix applied:
> > 
> > 	Current   True   This fix
> >    1.	   5.98   3.24       3.42
> >    2.	   6.01   3.32       3.52
> >    3.	   6.40   3.46       3.31
> >    4.	   6.11   3.35       3.27
> >    5.	   6.34   3.43       3.42
> > 
> > The original governor dropped one of the two remaining preferred CPUs
> > in all five runs. With the fix applied, both remained preferred.
> > 
> 
> That was temporary, on the next sampling it would restored the preferred CPUs.
> But ya, if one continuously does the same hotplug, it can get confused.
> 
> though unlikely usecase, this hotplug race seems worth to fix and fix seems simple.

Current logic in some scenarios makes things substantially worse
because it switches non-preferred CPUs to the preferred state on an
unplug event, and vise versa. I want to have _less_

Consider a scenario where I offline a non-preferred CPU after, for
example, a minute of idling:

Time, s   Preferred     Online
0:        0-4           0-7
30        0-1           0-7
60        0-3           0-4     // preferred mask trashed on offline
61        0-1           0-4
90        0-1           0-4
120       0-1           0-1

Here, at the end of 1st minute, the driver activates CPUs 2 and 3 by
the error. On the next iteration the driver corrects its own error, but
my daemon that monitors preferred status becomes reset by that glitch,
and waits for extra half-minute to actually offline the unneeded CPUs.

Overall, it looks cheap when used does something to CPU7, and it
somehow affects CPU3 status.

Thanks,
Yury
