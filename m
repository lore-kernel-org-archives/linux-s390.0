Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796666403;
	b=dBHR0M0C9bb/vOReedcOh0BEXOfCpJUJej6kN3i0gIpEqYHikn8hjXRdlrxgGxA5Q+vY
	 0MzizoQMMDU58MQpD2J+HONndKrbDd/2CYw788vF1BDNuoaGnUPCxqMqn9PRNZZ7zFHfM
	 3CzfpROzxVFTJmoxsAk6g8z7RKljdWZQA9IGcLBBcWDMZlXcDvWAn6BxtEpIFe4iemNkG
	 RZ64S5dCXBJ6b5w2fC5OHcFp2JNa+H6+A4U14qqt2JAQ19072j6X/OhO7LsjRxqG5pehK
	 3aKwrHPnFFxS3iGl1p8bJW4GzhNuyGjOVxCyljr9QJdBCXK7Q8dUfQobG3t/wV26qwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666403;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=Xyjn9kVplKAHv0uqUZgxulQW7qe2+tNGWZw/V1pCP38=;
	b=zgyp3S4DDLIaRG+K0BehR7OrrSV8BZcgoEX8unhgUp9ZSMBGxjJoBAw2sX9ubCC56kql
	 IAR76xr6LrAW2jhXrf08WFU0Eq8gHCkMZBuXgXy8glLbxlx0vnvOh7CV5KEYvNTkdhwS/
	 fFSk37Ka8bkcHfu1KvYiuD09dNq6BFpID/G8a9VlU/Xh3VeR9J7Dfv0h0D3+dTE6RGi+/
	 3LlCxLP4tPvI6w5C3F0rBr6OKaVGwjxPkglZ/lGEbJfRFO6cMtFN551f87TNS+IuXv2lJ
	 PrlwafpU6hkB2Aj7FOFPlqELVeiANIa+ujuEanWizIHBY/X/v9gFa4/wdVFv35wDYbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W8NnFraT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.2
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012002.outbound.protection.outlook.com [52.101.43.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A128C606A32F;
	Mon,  7 Dec 2026 18:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A128C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W8NnFraT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AKOkjGyGBxrY8LRQqUmRUUv87NZmm4w0V5fwtHEqH9GyPXPnACIgcd790TCR0PrlvsRkbodCdVem2m+5mGrI6/t9y9TaNbjGWzX8eNzzUqCvE117eW7XtbaLjFxavHpHRvyDSaK0aPzlTZR1qp0Lrd/TxluQWDZUriMlMxohQLhXnrXsguWu4bRuAXinzEMdkne9zkFGc+YRQe1acnc3J4itB4+beka6yXd1fTijyWULLDMoRDwbZH5tNzAA8A2IPgyGrLNPGfOhS3NZxZ4r5kzC79h0OjMlnSGzCvgwyaOA0qcLggEAQKTpw1FMjH8DCp95xRSLrw4n7I8Bu6yCfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xyjn9kVplKAHv0uqUZgxulQW7qe2+tNGWZw/V1pCP38=;
 b=CdJpLO5gwF5N1GEJoA2zdOTcasYRf4rf8geacvxqJ6WPLnx/2/J0vlf6XnnzPQqF7iOSoEb3fCMhZoggKyyQ4/LW4LIDgjooyk1bmNHG1giLLKAb1yRS7sDanWUIv2rjRkWXDMiB4LgR12mb7POeopQ6y4hwskIiMu77/+d6sIih4dNJJFDibDPQfps/1AYXP1Mt506p+Q01GvcnM2uuyTME0dFo71N/ai0azDlMxH2FAzzSbDRuqj1jYQjoilC9WxeNglVql3qVNLTEea7UR9RewaOwtcF/zPNzHOABaIiwWZyFLC8TiwwyFw3tzi8AR5T/ARI37sHhCsaB/aMj1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xyjn9kVplKAHv0uqUZgxulQW7qe2+tNGWZw/V1pCP38=;
 b=W8NnFraTd1m/eh19PoKmfv7Eo4SrqqUVWcXzWjfBXpDnBlmSxL1UR1Cc9Q45QHZTZKUq0TvwjpE+DU3GAhp5zRoJRWlwXkoqWZtDpDCha6a8mm3gQtnvkeGsEOYfhDcjn55mcMnoYfBNtzcsgn6wg+2Boo3ODOPp5fKWTBoEu0ebmGID3G0zG/getB1rPVD8oK7WkebxtwXYPBahpO7TIrOyunscOuEjXyxtEvUR6XcRv4xc8WQYyGptY+EKE9Ema9lRAy6fhlZBw9fDsIy8SZ192dbXKxmhSA0QdxrmfYQujUKzqYrE7YGME+6WkPtcwTml0UKHwJjTpwYAFQBlEA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by PH0PR12MB8005.namprd12.prod.outlook.com (2603:10b6:510:26c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:59:57 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:59:56 +0000
Date: Mon, 7 Dec 2026 12:59:54 -0500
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
	linux-s390@vger.kernel.org
Subject: Re: [PATCH 5/7] virt: steal_governor: warn on unexpected preferred
 mask states
Message-ID: <axb0Gst3W_EEqt4J@yury>
References: <20261113184257.621707-1-ynorov@nvidia.com>
 <20261113184257.621707-6-ynorov@nvidia.com>
 <75748781-c20c-4b1b-acc9-ba8e6e06cf60@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <75748781-c20c-4b1b-acc9-ba8e6e06cf60@linux.ibm.com>
X-ClientProxiedBy: BN9PR03CA0380.namprd03.prod.outlook.com
 (2603:10b6:408:f7::25) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|PH0PR12MB8005:EE_
X-MS-Office365-Filtering-Correlation-Id: e8b305d1-809d-47f2-a8fe-08df548be6df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|10070799003|23010399003|366016|1800799024|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	fL8a+beiIFJ0i+1NoLrWmjaceI97nuUyDjswvX3vHxYjIe2cx9a5JOjux0PM7mVpjf0OnMjqpN/Ixsz9fyDxjWT5XoP4g+Y1bAgeQ3Uzu5vMUtjfklVijFygGEOMsiDeHwZ1IS2C3M3GEhK27b77uSar2GC8imsRzMv3KoFZAK24hgNJKUtUb9OcvvhaOT6F5b67BddgZTNXzjjTCPSa/O9NuVmZtaUb0J8kzvNwUSVIyADFbTl0E2v/mwZqe9eAHPi028wKyZXD+fLwlIyUaza+jFxrrD2rx9Kf9Yc0nK3GQdr6UnOSFLdgluTIfG9+aJPk6NmIbMFuB+3e8YxtVmCRdAPdW2YMmxFFiIuxn7OJN/pRlyndIgJe9qOMcztXo9ZoClaiPzzYAiFDze+keDI/lnZN60qBLJ8sB/xrsveOycRVgpwLwHDTRJDxusIiCLBLzdrIyq27dthBGJilBQ6oojZVR5o6aG3w2HSyHIVNJ1ChSd9vH/Utl3mAzjXglFI/B3R/wy4EQx27fy1CcKOBjGrvvhO0e3M2WS2rFdLlVwts1Z4sGhZPmA64kfYu7QcKAlrqr75wRX3cYKfGHpI6nzKIGm4q6JM/GxaDQl9zcpdMVM+KVgmh+Wts5AHRUIMQNYQsQYfSQSZHiOEEvyhkXNXP7doxxAyZQ9zSJD0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(10070799003)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZjFXV25FU0t6NzI5ZzlobFN1Ni8zejRYaUdJa2NPUHRQeXQ4a1RibDA4UHZh?=
 =?utf-8?B?NzVDN1g4TGkrUzl4QU9QSUhyVUpxdmJNWTVXUWFEazVzTXJROHRRTTF5eVlK?=
 =?utf-8?B?YlhTSGt5ajMzd0hVMzRscXBKaE5mSkxmQ0o5MDd3RGVLZ29RZW8vaXpLTkx5?=
 =?utf-8?B?QmNTcjVGS0lvcjJaMlBiYnFWaktnb1llZSttVjBUcXpSSkhLajRFRnVvcnhJ?=
 =?utf-8?B?L2J0STFjc2w5WGxQOXV2amhqZTJuSkI0Mm1NQ0hkcXNYRW5RM3FMcmsxK3Y4?=
 =?utf-8?B?STNuV1haV09acU9RWVY0OWdHY1c3c0dyN3F3RDdPY0JQRkVzZE56dTlFWnhS?=
 =?utf-8?B?SnpqSXZNZ2tEVENsenNzWm9Bbm9UT0x1NDByT0dSQTU5Y0Z3R0JmeUpnYjlN?=
 =?utf-8?B?amIwWFN5VWsvbFFTaTJSaTZzZTR2QkRpTC9ZN0s0L0RBL1NxRnF1S0RKOXd4?=
 =?utf-8?B?Q0o0S3pydE5MS2xEY2k5MzZSNkViUWdkeGRlcjJDR1hxK1BZeHkxVk9rcGln?=
 =?utf-8?B?MWhZMWtTaVFCMkwvNXJvVlM4K1dVcWdObDUvVU1RMEtaTzg0YTdoNmxJMDNj?=
 =?utf-8?B?SjIvaXVJRmFheFhkMnN4TjU5aXRDbCtuSWJHL2JmcGZXVVFjaW40dVJoL0Fu?=
 =?utf-8?B?T1gyR3hBcUhCL0NIT2diQjlxYVJ0Z01oeVBhNnVqOFhFMnRuRmU2VUx1STFj?=
 =?utf-8?B?OTkxSjIzcDNJZTBKYldvemowYy9oRm9ZeWVaWWdJNE5mM1JrN09lMlpyalNR?=
 =?utf-8?B?ZXBNSGF4Y2VQSlp2MDlvRTNkektGWmY3LzNEQjhlR21mSkZCazJUczQ1YWt0?=
 =?utf-8?B?L1ZaNi9tQlgzNkNzYSswS0RmSGZJanJ3V2JJR1ordHI1eDFFT2xMOERLUEFG?=
 =?utf-8?B?L3RHa1ZsQ25lWTNZYVRvVGNCOStkOUFQUkNCZHZWdDluc2VyZXhEaXFnSGJM?=
 =?utf-8?B?Z2xQQnRITUY2cFRpd2xsVEpPaTk2TGVsU240QXlZR0Q4SlhuQXQ3KzVqQjVH?=
 =?utf-8?B?OEQ5VDM2THdiTGVoREtUZFNkSG1mRTNuVVVOTGk1eEc5WlVWWkd0YlJCcnBO?=
 =?utf-8?B?c3RzWUhWeGMxdjMwMzdrMll3Q2ZrZDc5WWRXSFFJYTFSbm9aa2tzR1N6eVlK?=
 =?utf-8?B?VzhiNkh5bDkrZFNKbHpqYURvU2ZOSGszVFJsRTFzck1LbHI0RlZRMHJHQUtN?=
 =?utf-8?B?enJOcmpNZ1hYT3krd2pXOUJYVThGdnQ4YWdJU0hUT05YTVVMTVZ3TWJ3b3Bj?=
 =?utf-8?B?d2dCZmlDRlh2WUJUUlBUNk5sWWZQWnJkOExPcldGUzhrOG1MSzA4ZXE0Sysw?=
 =?utf-8?B?Ym41cGNLNW5uRDF4eU1TRzJDY0VhVTRTeFk5dVV4VmtBZUd4TzdhU3NERUlQ?=
 =?utf-8?B?Y3pFNE1KNEFTWEpkcDVQbUF4czZTWnpPOFBDUzhXNm84Q0pGK0dIODgyWEVD?=
 =?utf-8?B?dGlldDBqeHVhdFpseFBYZHJuc0xpSHljMzJ0K1hnVXF5VzhCQUo5bUFxSFoy?=
 =?utf-8?B?YXIwa0U4SDBneW5SZnplZXEzVDk0VkZQTTMyMG5rVm50VFRIdjVzZ29Dd2R6?=
 =?utf-8?B?VlZORXZPZ2hpWXpSNE1BUDh4alJhMTVzV1dsMG1Nc1RuN0JaWjNBdnlBa1M0?=
 =?utf-8?B?VFhleVVhOCtjT3l3dFUzakFUVFJTS2tlZ1pTcURFT3dERXl4Vk51Zkx1bW13?=
 =?utf-8?B?VldnSUFPZXQrbG5WQk9vQW9XZG1TS25iYWVsNXRhNS9LRVJTZ3BlZEJGYldQ?=
 =?utf-8?B?eFpJVmFublpHVFY5S1F4aG16SWR6WTVVWTRTME9mSXJTdHZZeVcxYWJLancz?=
 =?utf-8?B?N2F2MURXZms1bmVlMVF0UTlwTzdXN2Q2RzV6cmYrMStlRzA3UWZyKzdxYVFK?=
 =?utf-8?B?eWh2eS9USThaNEhTRm5STnEwT1J5QkhyTExEcVpxSHV0NzNOTkZ5dWUxTjkw?=
 =?utf-8?B?M1ljOEZoQjFGeWJjUVEzZkVXbUhqSmZhc3U2MFhPMWV4aW4way9pSitoc3ZD?=
 =?utf-8?B?WE1lWXNlUGVmdUJ3MWluQTQ0NFgvTGViU0l5TkVIbFVwUmRhMmRrNjJyOVZa?=
 =?utf-8?B?a0hieFRpanlVMTVZcS9wcWs5elNUL0xjRmlremEwd1NwZU5sYjlFWjRjQ2hz?=
 =?utf-8?B?c0N5ZzVuWVphOTUxT05NZWhUbHFSN0gwNkFIeGMyanN0dzJyejRtdTFmbnlN?=
 =?utf-8?B?L1UyMEkralpsMjEzTnZ2VEpZQ29TcDh4ckNEeDFOOU5vZjAyMVpyQXNmTVpV?=
 =?utf-8?B?eWdsZ1pla0tTK1FwRzNVT2ZCSkI1WXREUjd3SjFUWmtCUWFhRGtya05MT05F?=
 =?utf-8?B?U0VwRkpqK09uQmswdndpdEliRkNaSHBoTWFlemlsZ0gzSk4zMEpicEhrNXZJ?=
 =?utf-8?Q?Us+qY+Wjpi2wxO5vl95WDozVYDX+Paw7QjCmZ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e8b305d1-809d-47f2-a8fe-08df548be6df
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:59:56.2657
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8WTyZ28WevchBQBq4t0jTru1G8r9Y9s1efLsQex9k4sVO8VKAz8MujtvWUUBdZ7FR6u/cbRHW6GGngQ0RhCNTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8005

On Sat, Nov 28, 2026 at 10:12:27AM +0530, Shrikanth Hegde wrote:
> Hi Yury.
> 
> On 11/14/26 12:12 AM, Yury Norov wrote:
> > Now that preferred cpumask access is properly serialized, and CPU
> > hotplug restores all remaining active CPUs as preferred when the
> > last preferred CPU gets offlined, the corresponding logic in the
> > driver is redundant.
> > 
> > Instead of removing it completely, add WARN_ON()s in the corresponding
> > paths to harden the preferred CPUs mask management and highlight that
> > this condition is not expected during normal operation.
> > 
> > Signed-off-by: Yury Norov <ynorov@nvidia.com>
> > ---
> >   drivers/virt/steal_governor.c | 9 ++++++---
> >   1 file changed, 6 insertions(+), 3 deletions(-)
> > 
> > diff --git a/drivers/virt/steal_governor.c b/drivers/virt/steal_governor.c
> > index 8cd5c0f3e3ef..c34d91267ec1 100644
> > --- a/drivers/virt/steal_governor.c
> > +++ b/drivers/virt/steal_governor.c
> > @@ -142,6 +142,11 @@ static void decrease_preferred_cpus(void)
> >   	lockdep_assert_cpus_held();
> >   	lockdep_assert_held(&cpu_preferred_mutex);
> > +
> > +	/* We can't end up with no preferred CPUs under normal conditions. */
> > +	if (WARN_ON(cpumask_empty(cpu_preferred_mask)))
> > +		return;
> > +
> 
> With this, we will end up with 2 WARN's for the same thing.
> Once here and once again in preferred_cpus_valid.
> 
> What we have in preferred_cpus_valid covers this already. Why again here?

Thanks for pointing that. This one is worth to remove.
 
> >   	cpu = cpumask_first_and(housekeeping_cpumask(HK_TYPE_KERNEL_NOISE),
> >   				cpu_preferred_mask);
> >   	if (cpu >= nr_cpu_ids)
> > @@ -150,8 +155,6 @@ static void decrease_preferred_cpus(void)
> >   	/* Always leave first housekeeping core as preferred. */
> >   	first_hk_core = topology_sibling_cpumask(cpu);
> >   	cpu = cpumask_last(cpu_preferred_mask);
> > -	if (cpu >= nr_cpu_ids)
> > -		return;
> >   	/* Find the last CPU which doesn't belong to that first hk_core. */
> >   	if (!cpumask_test_cpu(cpu, first_hk_core)) {
> > @@ -246,7 +249,7 @@ static void steal_governor_loop(struct work_struct *work)
> >   	 * else: steal ratio is within bounds. Still do design checks so that
> >   	 * module restores to active if CPU hotplug breaks those assumptions.
> >   	 */
> > -	if (!preferred_cpus_valid()) {
> > +	if (WARN_ON(!preferred_cpus_valid())) {
> >   		reset_preferred_cpumask();
> >   		return;
> >   	}
> 
> Regarding this series, IMHO we should split the patches into
> 
> 1.ones which are actually about fixing the hotplug race (PATCH 3 and 6)
> 2.ones which are needed only when the another write interface comes in (PATCH 1,2,4,5,7).

 #4 handles hotplug during a worker run;
 #3 and 6 handle hotplug between worker runs
 #1 and 2  also have a case today. If hotplug offlines the last preferred
 CPU, the scheduler is left with an empty preferred mask until the governor
 repairs it. Patch 2 restores the remaining active CPUs as preferred directly
 in sched_cpu_deactivate(), using the helper from patch 1. I’d keep those two
 together in the hotplug series.

I can move the mutex part of #4 together with #7 into the sysfs follow
up. Would that work for you?

Thanks,
Yury
