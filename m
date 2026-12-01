Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796161643;
	b=cVJyylO4IG1BSZgTcpS9tjqLJXbRDRwsFz30YZviYMgzeznBg8HpRq9jI1CafUn7lZDW
	 6DY1xITJFrUSAoyE01ZjVg53b6J8oRotGgYonmXowuzDnvydUCo3qM3jBMbxMMvtsK8KB
	 tVgefrYBR2K8wPsSeNRwhztkugz6tKY9wn3hUlmjaLDX2dU++7bXVUC3NsB2noVeN6Xs0
	 1fCXJUXtXzTT4gR1GEYT5nedSp0BUYSehSgnIulh3kwvbE8j3I2ENfy55L34K39ajmBW1
	 jkzEOy7nnJEwlX620vjAAuvBjHlGj8RVABvbJEK1jHxqSPhv8+2kH2ZlMV9VwdhocLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161643;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 X-MS-Reactions:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=nC5nb8ticc5/dMsvjHW6x4MpUyidxwCTZ7cvZsiAehk=;
	b=anQNHrvYwtpZWNswUoTOxau/MkkZFvsFgCFJe/5nF1TypjHh8OBNzcVoH2VbqWEbRtw0
	 Za+60dF+9yngOEiVv8wMNaNiLDv0Ng2KFN3NqJCEaGAY2Q1Z9I7sdLLz08+4HTSAfOxsz
	 sw5oWN2KxDKMb+8s0pDoWJVOMXuXudK94DL0qbZEY9KukznlSX+k9GHqDsgJu7IsOcGKg
	 KF1PTuRAIfvi2wvSxkqVRvsgar9zBFNuQofRUz56M83aR6R2pfO7GxUlyPQCoeDsIkx+H
	 mNYI0DQg1WXJa/lKwIJxSt6S7CuGOnmF1h6qBtdRwUnYYodLbJJqPtVOLmbLDyHoyAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mfJ8WIbu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.61
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010061.outbound.protection.outlook.com [52.101.85.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D6C606A31A;
	Tue,  1 Dec 2026 21:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mfJ8WIbu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ifhnXxAWLpgtF0GAqhj8crRO/3KzHFGpMWiHCSBkDKkGQ1YRDI/Ycgcx9oBlJtvUIuZ2OWxlQE/tn3RBcmJYnDK2mP7BQzlF/vuEozb2zeqY9hk7M7cQeUZb94B/sAYyinQRllUuj7hYI+sJBGXeHp5nTRNHNJ7ejQ+fvniLZ8GShLJl7umfIn93hQ20PbJl41JatK+jq6MokbYXzbrjHCAKfk9YPmTfZ91xQ9tIJ4gLzxHUTtnnhBDssKhn7vqK/ckC11m9QKYMxWf070zrvuoEm1v4lFmq/3iGwJ6JIrAWM6jXZR/LSlHEczzXDF2PNi1IvxRmLfNptMQzNJQQuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nC5nb8ticc5/dMsvjHW6x4MpUyidxwCTZ7cvZsiAehk=;
 b=b7PWLb1aOyUi/s7TictxGYms290hYYy5cECnq9ro49PK2F14bpcqgCcPzcw9KXnKR/DmMZ/GHp3lq3vozYf4YXu7tJ+fXhYS74Ijr0h7RIKOa0W+pWLkqPVW2r4MDxWbLNMNvuk9NB0NX+81ZNfudbv73dt8n4FNjdWiRNUNx/CSlwJQW8o6L+oIE+SPAnngPrEtEB48eo8wYtjK/XvqMX9dalLMCe26OWMdA87O55UTMzrx2X8MNWTmF111yvs4PkU1dacQh/MIYFmJzlr52PbcK3fstLiWOQ88+yYyin5qDClmTjUxL6SSTinHCvuWWFttxodHsijAI6d7LmAqLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nC5nb8ticc5/dMsvjHW6x4MpUyidxwCTZ7cvZsiAehk=;
 b=mfJ8WIbulN62Uy2ANEh0CjI3x74kCYrJpO+RMyws9KN4x2/le2zZCIbPf/vBRuxbYl5NDh7nUmtGjVdziCrTs3jHv7+N1nMm5yI5pfColrU+iOW0wHZ4VZhb0hWiTxd2mfCzWZ3xetAPv2nexnAIg7vymFQYDxhFJai8IdDztnJWH8n+CdQszlcgvg/tXZLSWF+MXCMroJuDpTMMYJW+YRizIq97bra1K4kLS/A1dcEz9xgKdpL4x4N8b7nchVFIycIizg8K/Svgl76NL7bi9lc5Yr9O6QfmoKSSuz8tIn+W4kGKllq4r4BD9gznBB8yyG8lAH5tWrWlWkABzdBixQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ1PR12MB6338.namprd12.prod.outlook.com (2603:10b6:a03:455::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 21:47:19 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 21:47:18 +0000
From: Zi Yan <ziy@nvidia.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, linux-s390@vger.kernel.org,
 Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH for 7.4-rc2+ 4/7] s390/mm: always clear
 _SEGMENT_ENTRY_READ in pmdp_invalidate()
Date: Tue, 01 Dec 2026 16:47:16 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <382AD8E8-026E-4FB2-8A19-76EA0DC5285F@nvidia.com>
In-Reply-To: <2e9cff95-87ed-4896-9ef2-ce712aa3c79c-agordeev@linux.ibm.com>
References: <20261015-anon_vma_uaf_fix-v1-0-7b977303b42b@nvidia.com>
 <20261015-anon_vma_uaf_fix-v1-4-7b977303b42b@nvidia.com>
 <0dcaca2f-7669-4b20-9204-68ed13d77ffb-agordeev@linux.ibm.com>
 <6EB52D7C-F253-4698-9A4C-B649E87AC603@nvidia.com>
 <ecaafbe5-f02f-4dba-8200-c66c26e5710c-agordeev@linux.ibm.com>
 <6FC6CDE1-3A57-4546-8C1C-6E68352D3499@nvidia.com>
 <2e9cff95-87ed-4896-9ef2-ce712aa3c79c-agordeev@linux.ibm.com>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: BL1PR13CA0375.namprd13.prod.outlook.com
 (2603:10b6:208:2c0::20) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SJ1PR12MB6338:EE_
X-MS-Office365-Filtering-Correlation-Id: 98400138-f982-42ff-5d64-08df4ff4abee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|4143699003|18002099003|22082099003|56012099006|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	BFnV67OowwfY/Z9EfjTzEf0/y+UvJDjsnIgn4DaOqzY8shdU/+13Svo0fuWFX89UdntuZXAHRuRe9yfscVAxvqUjLLXltqC+w553nAs+0TCA491caW73nMQV37G43NTam9IulqtUxpJCEuYl9S1P4bTMDlVeNkTEIvtSEctFpUMlfedRrB/a1L/uubHb5h77YdqT0T3edb2lgSvTKQ/IAgCm3ctIo1Px/r658kbAxy22oeX2AshqseGuicOK4CEvv56L35OW9dQOGNuVD7EtqKrTP5M/BiKEY/1q0KOU+ggg96T+yiIAgUKZUUkzDFRYvAgHPSDk9mqgC7PuFJgGL//0UHjHFuVi++SqmHYmdj1fLHltGyXWdLNkXzaRz6JDcc5SrWUD/85gDsmBuyWvyjrAP2JF/ZCUM3iEBsDZ4B2VEB8Df+lumT8h9226RTmWWh+ZjsAKD1K2+TT5X/dCshzaisBIR7Aoux4aDEI/m2T3xk7NnP6mCRGDuhfQUHWkI/4fPogUM+upPoFGgGl0VdJpy6B7lrKDr7RVS5k12v/HyhPen3dLITyCqOdHftnBfiQddO5m9tfrnbbr2ohnwHPGRg2/5DrxP8nx9LGKhkmSWczwS2lga/BBQ+sH0cCcHG2PfZiooeYSYRSoBs6nEeBPfGPwFtFTSHqHVgd5Zyk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0AnqqSn8WzNoL3OQ0ww3h2PTd4yb/WqojmefPqIRNfk2IHzMrkkK+TKoJzLp?=
 =?us-ascii?Q?I2cyMykfyCmtdcrQsNTKIJ8mQZXgwNeK7PaisOziS82DP+bbdbniDn75n6o2?=
 =?us-ascii?Q?X7xkwLJEDJOjt+tJ6HNpRiGa48fBBYOUNnkZ9UOv/TZ7Y7q8CJ+iQPB93KeH?=
 =?us-ascii?Q?w9BR7J6sy3XAWlEM8Pb/3ST6JOKMHbVj0jmnrGLrJIsauTBNwtLKGIXZso8v?=
 =?us-ascii?Q?mHVO79BA8WIqynP1s656bWbY+YNGd4g62FQUX5fXkKNmgYzvEH6yplF1/A2A?=
 =?us-ascii?Q?/8HXQdDr3x3WnGcS41+gz35DfRWsCi3OPGYSOLJn+9g4DJqcJZCri9NHN+B2?=
 =?us-ascii?Q?0PqcIBJsVGCKDlZQJITm1Y0s715xHaLb3O0vXs2qy14f0JtgSgpYU2m3AqPc?=
 =?us-ascii?Q?eOw6uE5ABaQ3rZDztrzdbEmTfQja5u+xtBtHfqgNGMD6RceKB62gyO6cT0dR?=
 =?us-ascii?Q?cgR/kyAp+zZ77G6EanZep9XL705XMpD0lmTPVPXWHIcOwwuUTOwYfh28sNJ+?=
 =?us-ascii?Q?BhAalWsjtxX4YZA1116Z8LD3U5zhvJhT3PpfWf4CRr7LlLMaivCZ31Tj0reR?=
 =?us-ascii?Q?rNSUpHTGCRww6MPrALjAvZrOs4PVU3yi4jDiRjSmoYqORWPbsWPiHC3l2/QJ?=
 =?us-ascii?Q?ChgvwBfp9c2hCgAheYe8hBNX/Shx9GHMYJJg6zxg46dH097isXbcU7uZvnBc?=
 =?us-ascii?Q?RGMnYmDsV/ZRyCGtCs/UoHYZcUS2JjDk/K24LRSwqn1IZYoDmH4q9Jtt7TEw?=
 =?us-ascii?Q?6RMOcdztiEp5GHfC5Ad/4EkAOU4tKoXtBYNRd2yDkY5qbyc/bWuzUiRecD/5?=
 =?us-ascii?Q?HXRySkOKnWfy7KRTbO4rYWt4Krv3GoKVE/1wOrSznArGPGiiktI6NkWXJmtD?=
 =?us-ascii?Q?grIouLXC9N4DHEV2FAk3qpvXY41oSvVfJkHfSfUaBgQHzg0h9VfpFqdT8cPo?=
 =?us-ascii?Q?uQNCujpXqDz1S8c8TR2eX/gmxibtZosCUdK6ROLb3e+USCXVu1dfDFpVTemq?=
 =?us-ascii?Q?wEDhGWwoqCtTTGzO9tvvYt9ma5tX1eXKZKQbTgx9/yw6yAJZ/RQ4qqNADJh9?=
 =?us-ascii?Q?id2HFY3oEj19xz52M4Yaww+yT9pJJWtAlkOpbacc1GT+EB/41BVE5bTP+CZs?=
 =?us-ascii?Q?EB1vNtOUTAR4epfA4JsyneRlbCGvkyjTK7tHzNs1Dy7oniB+/8ehM8TcoFk3?=
 =?us-ascii?Q?QuKIWejWysvDcXZaLrjgCyLLDFr0K8E80iV9TS4RrYnIA5qSZ1wx1JCHo2U5?=
 =?us-ascii?Q?zRlnCS38Pyqcifc6HTXRcWBIgeUPgzUBwllK7T6Q+5oz5f2bQqdDmwDdBh6V?=
 =?us-ascii?Q?CBgTGCmnOVLS5C4fcHiYW9XCB/nbA1Bzru2CF4clJqjV0FDE7r+EZyotroft?=
 =?us-ascii?Q?+jCBi+d1qN9MLRNnCZVvLsQor1dTw4GPjbe8n2MYYb6Wek0dcdG/WYQiWEAR?=
 =?us-ascii?Q?Nh908uTGi0ZtAFqwSxnPYzMsctAuzzyQHsjUJ1Jq4k7ppI3ROSrccF3pNCsN?=
 =?us-ascii?Q?cbyRb1J/517M282tDWYg3KHAbnPfwxYmUydzu/qcHqxv3cHLyilh9hW1nUkN?=
 =?us-ascii?Q?3n9YkLRLEsjI60GMvVeImiUK0IA7W/E6rwl+Vnghce2d/s0xjeRt3+aSbd7Q?=
 =?us-ascii?Q?FJ2Cfqepr6SegditVj15FzUKMl9YZu6XUjhujjEUbVC8cWnrY7mkVAZntfvQ?=
 =?us-ascii?Q?AYJa8SmZyvw+YdODpdgbakb5mi2dDAc4v6ZOGu1E9gsO4we/tT3HiSEchQvE?=
 =?us-ascii?Q?OXin4Qt4Sw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 98400138-f982-42ff-5d64-08df4ff4abee
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:47:18.6617
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oPi0bgbycF7Aq6dxN58Qlq/1lt0B4vw7iR+vg/lIv93XvCQvro9YWmpXAXgfOCq2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6338

On 1 Dec 2026, at 10:41, Alexander Gordeev wrote:

> On Tue, Dec 01, 2026 at 10:06:11AM -0500, Zi Yan wrote:
>> Thanks. What is the plan for upstreaming this? 7.4-rcX or 7.5-rcX?
>> I would like to keep track of it for V2, since Patch 6 and 7 depend
>> on it. In addition, I will need to convert 3 more places in V2 to
>> use pmdp_invalidate(), so V2 will take a while.
>
> This is 7.5-rc1 material. Do you expect v2 could make it into 7.5?
> If so, I would rather get it as a whole via the mm tree.

Yes, I am working on it.


Best Regards,
Yan, Zi
