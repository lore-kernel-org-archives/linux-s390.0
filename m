Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796137583;
	b=16FV/1BiZzfZYiPu8Qa3OOWpR7/zKCV4xUE6CXmJ+OUTaWRNmbQr4bPKgwqaRHBf7XTP
	 xJKKxFrS1v+fSKf5eND2pvd9eGJbu319uikuypjPl1K8faNs2ti/UBwX/75g95cQyGYZ4
	 GQzDzP60bIS3C3NVmuI/2Qg++wf9cknpzAVYgc2rMfwQkFLo7Mymn9BoCabjZ4xNw7vf4
	 eyZHgrjTppYQ8R62Un+LB9aWeHCqTABJ4rZuo3jYOcTUTZnGE48uJQhiT3GA3O7fFOkiU
	 z2JLkMuBMmX/TsdGhCuTXkJNUFLMVMJn7kevOayPDs9qBHwB9Jeqx+xn+B4rrpOJaTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137583;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=xUdCEoXO1GHs9R1HkH1+3VedJmswNcQfgfAGxzcnfzs=;
	b=2PiAtSlzEO7kIXQ+kX9T5pHDGbpDC/7OARqd32Np4wnrtbtOAd4Mbcu+tk1t85fPukSS
	 qCzI+4EVNM7EzbFD864IAmixyAOE7PWVbz9+JIjwOVbcIDc246HDGsxRu6S2BEG27olyT
	 pre0sHBsM/mke0mQLfr9wj4CkEQYEmQcoDzZnrAXB5DkLhOSJS9HQ7H8ACU4KD+WYx7XL
	 m6lojPYtDXIZQs2KTpm5024SCAaUM7gDRbGAqFD50KMtL8s2UOD2iqbU3aB609MasUUZk
	 pU4l9t68pcKqOEILshI3bhiDWCstuwoLmT2hrJXX3bH4Yu/VxowT9eRPOBiYc+F8tPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SlhqFMKk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.5
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012005.outbound.protection.outlook.com [40.107.200.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D432606A336;
	Tue,  1 Dec 2026 15:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D432606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SlhqFMKk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uupZmY0gffuaDy/BHs706S9HHjyB7NnNF2xX9N0gDtC1lzQfQK+8mhINFqwmXfp7rEG2NFk0a3ZxHfnzle3r5B6uDIrhrJkd+TC/Ncp0Jd1bCnu2D9tijjtdDAkABHQogXGrmqEWz/QvLr6Ug70l/qNdS28sAX66TM3ZoHN/vkp4YpDYCPTlODQHBNeCXtU+0hrUGNq8ROBpcZC5SAQRvbKqlDHC9Kckdu22Ksj1TYYwtjZ3bx588PzGv5W9WY88OE7mf0g32VltHxkZaxqgB3XB3+PV+0kVeTl44CCNfnxio2ytaYvepYGcFrNDjYAHsUkzEh978AD/90r3egFRoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xUdCEoXO1GHs9R1HkH1+3VedJmswNcQfgfAGxzcnfzs=;
 b=snTwr1r1OF2svtr2KHWWmV3GMFrk6u99BTWbtNzmRuQmF9n2xtP7DHGHeymMzS3N6/znvUb7LlfkxDcbwtao0O1MbWYWBbikeNXvJvbOPCvbOlkRg0AbdpoXeKfwS6dTtMB5sSPnXmB7OWhxNjZJEt4IghI4uM55FVJXzOYjmuUXG4AYSwqTbbhWkzgXTfJjI01F8vR9vDAvgoiY3PZ0NHYk97vI/So3tH9fIk0ODZUAwsf2mfjvkiCGnXw+fsSnzdS3R3nsZks7EK1q2UKrwq6K+lBBkOqbMdFLNEXGso5j+7q9VIT+CaQaX7qBH3BxCqnO+r1oWzzNnFmR02dBhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xUdCEoXO1GHs9R1HkH1+3VedJmswNcQfgfAGxzcnfzs=;
 b=SlhqFMKkdF+hmes3MfAW627wSl8OnzaqMUs46RSCDu3tmFzFvFxHQZ/SeVycUJjxCOloZxVAW7SDutAEsEGrrVJCx5E8TJW5hQeJRw8yfYFgYK8cs6UOJ25kWxjvrg0I5yKmwNGN12/bFxOsEuuauJ8Y6gjw+Cj3y6dNhm4AoRH1FcrMOaJfQ/xxOwG6EwlndVIvXGH5lqVlUkml76vUadcd8DrDtOSTwV+rPFOzeuxgHT8u/r18RjinLJUPfkCxStJaG/plGP9tgWeIDHDbXmpQkv2kYa8I+lMMEkvumXkqY0qa799XQJmxHq7r6eNhUFoOOKIcpa/uJZPlSPRRTg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DS0PR12MB8018.namprd12.prod.outlook.com (2603:10b6:8:149::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 15:06:14 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 15:06:14 +0000
From: Zi Yan <ziy@nvidia.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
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
Date: Tue, 01 Dec 2026 10:06:11 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <6FC6CDE1-3A57-4546-8C1C-6E68352D3499@nvidia.com>
In-Reply-To: <ecaafbe5-f02f-4dba-8200-c66c26e5710c-agordeev@linux.ibm.com>
References: <20261015-anon_vma_uaf_fix-v1-0-7b977303b42b@nvidia.com>
 <20261015-anon_vma_uaf_fix-v1-4-7b977303b42b@nvidia.com>
 <0dcaca2f-7669-4b20-9204-68ed13d77ffb-agordeev@linux.ibm.com>
 <6EB52D7C-F253-4698-9A4C-B649E87AC603@nvidia.com>
 <ecaafbe5-f02f-4dba-8200-c66c26e5710c-agordeev@linux.ibm.com>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0567.namprd03.prod.outlook.com
 (2603:10b6:408:138::32) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DS0PR12MB8018:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b47da32-1c65-465f-3661-08df4fbca460
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261022105027099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	yhV2r/vY+4UVz4G2IOy56OubyBDbvEsgue7R8LQX/0EdDP8gw+HiD72Qm24mmhisfzEr2ivS87qssjNN4zVjpkI566SUMTkvmAK5sLZQc9Op9wnCYSWQfcwQ73gWrAiAzKWrMl+z0bLq0nRnc9R02P2vs0sSMzgD+76ipbUZq+j5Hy1sdcUXbcPLtdzsIINJUcLITiyVrACeihlFjlaxDzK2ArDhiy2neWCzG11ZpQG5bwAq6PtNG9nXaclptrurgTW9inoZPdsbO4zQB2gZJV/FX5LIw+Sp0qa8QlomJ+sN2+eOVuCb7omCVaonJbFcjR27fMgW7otWYcy+jJ7xRqgILwb6QLmmnLQJ7s4/ZeZknWklS9Ztf+25sguRuw+EBK9fh6DWYAi9h58RX0ObT9Okd/7Njp18QGCVU/J71JVD7bOTj+MJjXregunzxY4Opn35kgwB/TEhnJvIMZ1btuQodksNzZRO8ruWB+gypGv25xcDMiIkjOC6wJaXC/cjLpjh1eZeGjCWavI+FhwyCGb+YwqAmgoH3LNBA6yru59r+YUS/S2Qxs2xQadxz+U5LsCqDCJXS2yNe5KAAcztOLieBmUK0qBwcS6bmV1bxWRaOVshP/isULBNCcJXi/799jY7OkrQK0TDQPte3YBKrSXwE4FoKPkVvd/DaDZzIgA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FMf++OBa2Df80OwslJdUHTwC4RuntLTcxY9+iVOFBWJ28fwHwwivGnZgDJIU?=
 =?us-ascii?Q?QDfihbfQViHIbjhyQL7u3QedlPhSvpyrMe7Tmtwva0kj7dWhnmNFgFOgtze3?=
 =?us-ascii?Q?m1LRv3X2XPNKTrhrs6EtoUq8/NjYcSxmxJ7B8fZHmb11mCIxk7zBWadmnVQX?=
 =?us-ascii?Q?IiRDVW6Jvmhb37Ys7YNPcUmtCMbctHs8jscfH48rPWPnsaXXrnTbRlUgjNsz?=
 =?us-ascii?Q?EI3togm3M8KKRUYMHXh6I8/VJQkA5TCgWqV4kZLoUlZsEnxnkY5EOgGS2o2j?=
 =?us-ascii?Q?aHaYT3GMR5eOlQkL4mpnYSc5j4hCSf8fabRPhXzgszYWxvH+GmLefyPOlf4l?=
 =?us-ascii?Q?7mRHSw2ICTLloGRLy2YQli1OIbk3iT7Kjso+rhAMPLQ05c/R0KsQES/k0XNL?=
 =?us-ascii?Q?6T51+vuvus45WzgfPSkgEd4S9epr/L1jnRh4Ia6jNCx/ti/fDbSOxpacyhuH?=
 =?us-ascii?Q?9J8qKmD6Bjw2FqrmgYLVoZotJdqwPtM6T1RBTpkBB2b4YlPAyMKOdTTPHdBC?=
 =?us-ascii?Q?Dr87gISlU4wB7nbFSNWZybz1bv5RdkQOmCuJfLGzPbMGVx0Ajsxj6wOAWHnt?=
 =?us-ascii?Q?5ShCK9r9eqiYtRw3PtVshj5Zi1Rn8gAMRDyCmvv5z+DU5K9RY5KkswBZE8H0?=
 =?us-ascii?Q?zdZatMddA1RGGnDmHPdz/5tVv7rVsWj9TV2A1Dq0QG3QUkK7C8qKf16KvlDt?=
 =?us-ascii?Q?W/Pcxo9+6Eh/bin0qREOzI4RqfcR5Q/c4uWuUnYEKs/rxlDrY13eGMwtO9cZ?=
 =?us-ascii?Q?9k03SkGkLzFZWkioEHfqaKxS9nYH3Ai1EAFwG+jY2TN2KDNOJDrkkBWMkYq+?=
 =?us-ascii?Q?NwEj+7Q0xjJjJvgYMTc23zpSe5gdxokl9i+2UiPRcy8FDaSF8wm4xWWmvIcH?=
 =?us-ascii?Q?DL//brJTcP4Dejzbym0IabJLqNzZs+7r5gsrRoNJqLJJXhuHjFr+w1eC6q+/?=
 =?us-ascii?Q?T4GXTV9xQmtzsBebGEPpuq/i/CdCsGHARMnyOOaMoeEsuXHN8fa3J5d0FiS4?=
 =?us-ascii?Q?2ZhBQFVD0qpFPWJU6kAdYmUb9CUD+crU7/dIUnK4waUhT9VhBJA3GVWEuVAv?=
 =?us-ascii?Q?2V6Po8ADWB9euXXLr57BnYZt1UBHmuVFP8gE7tGXpS3kRScD+oJ3FllUivMb?=
 =?us-ascii?Q?SYBHQtyJLCuU88mcdFcvqqIX/5wBryqeMjqH0DFK8o9uVuk8iYmMbpiouQW/?=
 =?us-ascii?Q?X0em9M0I6OKYy+bpL/Gw1jNbwk5uevEgrnXgOwf6bSsB9rEad1EYz4SqVVaL?=
 =?us-ascii?Q?Fp9G/Tm1dssjqpldTYhQvN3XowCEwdNyVby1MHcAWNO3WAAdDj6DUcjrqEiR?=
 =?us-ascii?Q?wQPUFIsJ2RaUs7TKIw2zXRX8Rw4FJtnp0Tsnjp2GcfFjbGcixleefU3176yg?=
 =?us-ascii?Q?CEno+D8Whm9TnHymxjtBs1b4SARLt3jlVUISNTJyBllZblQZqNWSc9MLpA+m?=
 =?us-ascii?Q?SxCTGDIrG/wIteqdO1yleudHk3zupUqW5hedfgJI12Tq1qkbRzBXIBMElObN?=
 =?us-ascii?Q?z9Zziw+1ilNZqL8bw1humqtkyceoKylMgW6hln7uJ/Nkg4QGWles6UMfjcYg?=
 =?us-ascii?Q?Yd17Llbq9pg6430GycNQ7d5w6NNjIC2jdACGLjrQ1fczGr/fABEqEHEBMWdg?=
 =?us-ascii?Q?MHODo0esRnh79LtR34ccdgwUrWBvH/7SY+Ou1skeJXXHfvuwf9sKxFAOp+12?=
 =?us-ascii?Q?zgEElQpcKwOXtT5D42SoRm7vECD4gEfXcPGsQxW8ctsw/aUR/59D6TA1eBrp?=
 =?us-ascii?Q?zyVMH71ekQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b47da32-1c65-465f-3661-08df4fbca460
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:06:14.1688
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZSodNrm2RV64Gn4OzsagoTKzaQaVXmo8QVeoZN29APgcOzDycWz65/11AjCMlAL5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8018

On 1 Dec 2026, at 4:20, Alexander Gordeev wrote:

> On Mon, Nov 30, 2026 at 11:06:11PM -0500, Zi Yan wrote:
>> On 16 Nov 2026, at 3:06, Alexander Gordeev wrote:
>>
>>> On Thu, Oct 15, 2026 at 02:13:04PM -0400, Zi Yan wrote:
>>>> pmdp_invalidate() sets _SEGMENT_ENTRY_INVALID, but on s390 that bit
>>>> alone also marks an old (not young) PMD, which is still a valid mapp=
ing
>>>> that GUP-fast follows. Without CONFIG_PAGE_TABLE_CHECK, an invalidat=
ed
>>>> PMD is therefore not pmd_protnone(), so GUP-fast can grab a referenc=
e on
>>>> the folio and, as the PMD value doesn't change until the caller
>>>> finishes, the recheck after taking the reference passes too.
>>>
>>> I do not quite get how where pmd_young() (or whatever) participates i=
n
>>> the scenarios you described. If you meant something else, then the
>>> wording is rather confusing.
>>>
>>> In my reading it is the notion of pmd_protnone() decisive for GUP, no=
t
>>> old/young.
>>
>> How about:
>>
>> pmdp_invalidate() sets _SEGMENT_ENTRY_INVALID, but that bit alone does=

>> not make the entry pmd_protnone(). Also clear the _SEGMENT_ENTRY_READ
>> bit to achieve it, so that GUP-fast can no longer grab a reference on =
the
>> folio mapped by the invalidated pmd.
>>
>> Code can invalidate a PMD and then based on folio refcount decides
>> whether it may drop the mapping. That relies on GUP-fast backing off
>> from an invalidated PMD, as it does on x86, arm64, and powerpc.
>> For example, lazyfree THP discard is about to use pmdp_invalidate() to=

>> prevent GUP-fast before dropping a lazyfree folio.
>>
>>
>>
>>>
>>>> Code that invalidates a PMD and then decides, from the folio refcoun=
t,
>>>> whether it may drop the mapping relies on GUP-fast backing off from =
an
>>>> invalidated PMD, like it does from a cleared one. x86, arm64 and pow=
erpc
>>>> already make GUP-fast reject invalidated PMDs.
>>>
>>> Why the code change itself looks fine, I would love the commit messag=
e
>>> to provide bit more details.
>>
>> See the second paragraph above.
>>
>>>
>>>> With CONFIG_PAGE_TABLE_CHECK, pmdp_invalidate() already clears
>>>> _SEGMENT_ENTRY_READ, which makes the entry pmd_protnone(), so GUP-fa=
st
>>>> does not follow it. Do that unconditionally. As noted in commit
>>>> 7b4dde5e40ad6 ("s390/pgtable: Add s390 support for page table check"=
),
>>>> an invalidated PMD that is pmd_protnone() is fine for the remaining
>>>> pmd_protnone() users, which run under the page table lock or are
>>>> lockless walkers that should not follow it anyway.
>>>>
>>>> Assisted-by: LLM
>>>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>>>> To: Alexander Gordeev <agordeev@linux.ibm.com>
>>>> To: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
>>>> To: Heiko Carstens <hca@linux.ibm.com>
>>>> To: Vasily Gorbik <gor@linux.ibm.com>
>>>> Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
>>>> Cc: Sven Schnelle <svens@linux.ibm.com>
>>>> Cc: Jason Gunthorpe <jgg@nvidia.com>
>>>> Cc: John Hubbard <jhubbard@nvidia.com>
>>>> Cc: Peter Xu <peterx@redhat.com>
>>>> Cc: linux-s390@vger.kernel.org
>>>> Cc: linux-kernel@vger.kernel.org
>>>> ---
>>>>  arch/s390/include/asm/pgtable.h | 8 ++++++--
>>>>  1 file changed, 6 insertions(+), 2 deletions(-)
>>>>
>>>> diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm=
/pgtable.h
>>>> index 2d5c2ab06de98..fe1ba746203ab 100644
>>>> --- a/arch/s390/include/asm/pgtable.h
>>>> +++ b/arch/s390/include/asm/pgtable.h
>>>> @@ -1781,10 +1781,14 @@ static inline pmd_t pmdp_invalidate(struct v=
m_area_struct *vma,
>>>>  	pmd_t pmd =3D *pmdp;
>>>>
>>>>  	VM_WARN_ON_ONCE(!pmd_present(pmd));
>>>> +	/*
>>>> +	 * _SEGMENT_ENTRY_INVALID alone also marks an old (not young) entr=
y,
>>>> +	 * which lockless walkers like GUP-fast may follow. Clear
>>>> +	 * _SEGMENT_ENTRY_READ too, so the invalidated entry is pmd_protno=
ne()
>>>> +	 * and is not followed, and page table check does not count it.
>>>> +	 */
>>>
>>> Could you please remove this comment in favour of more descriptive
>>> commit message?
>>
>> How about putting the comment below right above clear_pmd_bit()?
>> If you still does not like it, I can remove it.
>
> No worries, please ignore this request.
> I am going to pick this patch for in a couple of days.
> I will adjust the commit message.

Thanks. What is the plan for upstreaming this? 7.4-rcX or 7.5-rcX?
I would like to keep track of it for V2, since Patch 6 and 7 depend
on it. In addition, I will need to convert 3 more places in V2 to
use pmdp_invalidate(), so V2 will take a while.

>
>> Clearing _SEGMENT_ENTRY_READ makes the invalidated entry pmd_protnone(=
),
>> so GUP-fast rejects it.
>>>
>>>>  	pmd =3D set_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_INVALID));
>>>> -#ifdef CONFIG_PAGE_TABLE_CHECK
>>>>  	pmd =3D clear_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_READ));
>>>> -#endif
>>>>  	page_table_check_pmd_set(vma->vm_mm, addr, pmdp, pmd);
>>>>  	pmd =3D pmdp_xchg_direct(vma->vm_mm, addr, pmdp, pmd);
>>>>  	return pmd;
>>>
>>> Thanks!
>
> Thank you!
>
>> Best Regards,
>> Yan, Zi


Best Regards,
Yan, Zi
