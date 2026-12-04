Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796357907;
	b=zpTST+REW0lo6DQuHtfe+q2ewTTtAyy6+f1C0dj6kzSASvhRThl1kx+d09762dkGk6TI
	 QiwUaWODxYYnnk8vMXcXOYPkae+fYD2XjOxSPLUB5/2d4vBk7NUPpnfEkCl0qWTfaxZO3
	 ZzP4WN1AJW7w7NIj27/6YMz+YEsObfVPkRkCKB6WJNFBvJLQxcAc72shOiEIYZ5K7Ux9k
	 bNZY0DMS7iNdNDt7xNMv6S1l4ikLOXQ2JCv2Vdksx/rNoe+G2w4xzTJLfsfPAkC0LTIcz
	 RmECpt/Le9sqQMeytJDA9kMGrXI0X6npBgAK+lM+Sm/n+esNuG+3OpIXR0iKkTrHifA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357907;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=FzpDX88miWT+4EA3ilJdv05T9gaBbBs3ud26/kUMrL8=;
	b=c3lZYbdiuyonYl81K3dV0ISHJh4LPhl9yMPVgNKjFhwnoRb51Q/PuYfLzSL408YjIR5i
	 7gMH8fOj9xPj8gf2IkCVY37jhTv7M4H/9jb3Yvdo71f/5vBS3NVQuMpYgT4vlwnOT7/AB
	 mu9rTGJstuaj5Cy25rjnRTcXm6GSH2skD9jvWpYQGblxcKJnm4tkFoA/enRA6xgyvv8yq
	 1cbNIuQaqHdfr/MELQvUn69IRiSGtDZjflEm+IP+2o+JHMhoqctwZaQVZxj/9+o89uZOl
	 nAR30rx2KIAC0yw3Ehv6ftkQ4LBpc7AcYhjqWDqGAgT9BJFTiYCUuwtHH7yBkFXVFdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FDy1xtDI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.15
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010015.outbound.protection.outlook.com [52.101.46.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983C860A261C;
	Fri,  4 Dec 2026 04:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 983C860A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FDy1xtDI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oCyMtghCLijSo59LSSV9MHgJFCi3rMbzM9tS7FcCySY1vmSLpqWYViBPI77uHP0DTPBtRI2vzqRBU7YUyiQC6UC0sxFGia57uE4qlWbtBd3BS7qDFxXBCgHWVP2oiKO35zT2c5YvZ7HuOZbOC6kKtL0Ib6M1yMIcEv+4rFWVqQX9PGLEBEM7jFkSbdrWNaFp8frIyO/uUvQ26jSXN3SmfuKYQBuEZkncDL7FV5tAnrp67TlbHh/ClL5NmkJauenM7SJj5iUXvzoxxJXIPBP4QztY0+Yw6F110jb+E9GQiuyjd19C4FJVscpSPuCX8IPPseF/ZoP3JzJyOxnQJX7aig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FzpDX88miWT+4EA3ilJdv05T9gaBbBs3ud26/kUMrL8=;
 b=AxciSjcvuIPxmi9jJbY2hU6SSomqG0mCtQ8JYYoG3/wNXyYwcY8XiGwM3w6f8QzoGtwVOIg7dgRPNId6pVKn5iouXdFCZaxs/wvJI0jbPP+8TfJgo+yu+W7lUg+fP7qN6umkRQGOo1bSvIjMQkXXgEtvUl7lgf3valqNiAevOwrigoljznqQW47It1627jyJRLdgsOYQ+CIFv+fq1ygmbPg99FQF0FLEiPy+UuLXd1BCl3wGsLB7CLu1VSxDtLyjSQMAt1ovtg4Z4xXJ2AkPmF0spHZlnv2muF9JI5kWmCjdrOKt6JHrlqHNzPzpztV100y0sAk8acGGIN8cGI2XWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FzpDX88miWT+4EA3ilJdv05T9gaBbBs3ud26/kUMrL8=;
 b=FDy1xtDIrPc4yTnLexuL+aWShmTcmD3+p5G4rsfFRuFT2JWitkfzE+Ww0XTH1uxy5HvB6joUSQFxak7fTL3NFQn/8aJ8hLPt4ppMGJKKfjr9iPJo5Ic23PEmeIiBVUOwG0hsh9U4fv+dnSVZySe5spOLyXWawhUO4/AwXuiCOIH/ztOVQWspV0IXDl8LFTigBpgQ8CHJgdt+K7rdreKgBbbGBbWAfItyhOST3bzwi+Y20KofQ8hwSfjBgzaqplfVieVQF5gm03ud3hzcFOxQ0BdCmXrlnpTDevhllW7F9Y0z0ebKYpsaQO4+iUpB61GpGnCD/3N8Xa8wSnYwq43xBw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ5PPF0AEDE5C3D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::989) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 04:18:20 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:18:20 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Thu, 03 Dec 2026 23:17:53 -0500
Subject: [PATCH v2 5/9] s390/mm: always clear _SEGMENT_ENTRY_READ in
 pmdp_invalidate()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-anon_vma_uaf_fix-v2-5-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
To: David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-s390@vger.kernel.org, 
 Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: CH0PR03CA0422.namprd03.prod.outlook.com
 (2603:10b6:610:10e::19) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SJ5PPF0AEDE5C3D:EE_
X-MS-Office365-Filtering-Correlation-Id: cfde9982-0a7e-4ebb-7678-08df51bda11c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|22082099003|18002099003|921020|261026140227099003|56012099006|10067099003|261028144727099003|261009223027099003|11063799006|261021123027099003|261102123227099003|261022105027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	Pfs+YhLMMRjcWkaL9OYIqSr6U+cPyOLhlpYxUZpqfb/ekk78u/9/JzBOCU48naEdav5W6Sa7fnLUzHgK2rxpDmcRZ91IY987MrBGGXOlIDMvnFbebqTwWhVLIq22ZF5TW/q7FcjoxJ2GFZOj9Hr+54n7DU0TyzLQftETAnn3WOjgOp43RVMY5jPT9ULdE+dri2/BZC5s2ZPPxv5I49A7G7SpMbYVcJQfcito/lWqu4mTanmiQFZuxufeCVseVKbO5rGBgnIZ1rbst91WXjy25LM40WALOnuWUPUs8vK59vKtkFXRRa+7zqruCL2PojXdSMio4NwMjAimIoLUW7+m46VhKCw5LPcR30JmWiMD+CmjBx0Ez3KNrEXKU8XBtiUbPBitPFJec5Pz9ZreRmQpbtdf9WDnq0xRm1I2x7+zS6U+icZCmo3T0Bol3NlUMzvU5xU7gHhdQpyiCCHyCslyor/4U24TFIKyLoPxF+DUt/NYql4cKabqQTIAuYGTRYgq+PBNEhy390ZpI7csdAuUKuesajA8ipJ/wUgNm1eE/u1kjj2jnVPjbqMKZr1QBPlfiGnZWeBrFvMVNzkd872DMC52NoOuwWzAA6oKIG9iX/h8E2u+g1bybxqX18Y1oxRoZI34/EL2i7Nv2ztOm8Z3zmHYVNgw5DPTIaOxEDKi3Kj31aVwqXdNo3aOhCuxYIVP7NXPI6hj98o6LhysgcvmpQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(921020)(261026140227099003)(56012099006)(10067099003)(261028144727099003)(261009223027099003)(11063799006)(261021123027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a3hJU0drMktDU2ZkRHAvMUJMRWxnTXZtQnVwd2dybkdLSCtYYXBQZkRuTVRs?=
 =?utf-8?B?WDNLVjNadlN3dzd1SkdlYm9oWVhHTTMrRzd6T3lDNjV6Tm5EMGFlRzlDaW9y?=
 =?utf-8?B?NkNBU0lpcmMvZ215T2pnd2crKzNxdDBvR0FSdDhLeDErSUlnTVBOWHRiSlBM?=
 =?utf-8?B?OUhUcnhla3I2Q0ZSSW1HVThjZHNnUlU3UWJ5VmE5NlhlaHpDMmluWmpMNkZp?=
 =?utf-8?B?NE9ZVE44RWcvQTdjQ0lOQ0xESG0xL1A1akNHanI0OFV4QmRJckZFcU42Z3Mr?=
 =?utf-8?B?SllEeXNlbyswYkR0OFdrbXZ5TTdYSTJ1ZFg0ckx2a3JEZCs4cGF1N0ZNeDhj?=
 =?utf-8?B?dFNhbHIrdTVWeTk5WGpmd2t5KzR4Uy9vYjA4eW11Q1ZQSWpXb2dPN1pRSTZ4?=
 =?utf-8?B?d2JOeVlSRVhjdVc0Q0hxOHJuVm1RSEdHZHVQcURPTGRwY1RXbHFWRWlRUi9t?=
 =?utf-8?B?cldsOTdaZk1kM2pXQ0VJeEd0RzBmRE9ob3RuQ24vY1QzdXFGUUNuM2xNV0RI?=
 =?utf-8?B?MGphcnNxbmQ5YkNPdDRsbGRoSndwQUw0N2JzV1NrOVhJb2ZjTFc4dTFVUkpI?=
 =?utf-8?B?anNwcXlCUkVTWVdEeVlQQ1NCbXQzSTZrTnBIcGErM3dOMXpuM3Z0cXhoTnor?=
 =?utf-8?B?bUh0aUtRTmRwTC9LRkdGYStmOUk5OGgwTFRwK0U4dWNwVysrU0t1L3pIQjdJ?=
 =?utf-8?B?Y003Y2hPWVdTMU1aOWJqNG1GaENUeWR6RGNHaDY1cnEyNXZRL01EODZTdTBG?=
 =?utf-8?B?S3Vqb3kxbEZOdEtRV2lHL3BJSnFaR1ByUFNSSzMzaG9FU0tpUXB3UjJZYlA0?=
 =?utf-8?B?d2hiaGxadmhwMmpoR2d2MnRYRTlKdHhRTkRLSUZRY0lCdFY5UDU3TitYdWhT?=
 =?utf-8?B?cTBPZ2VvUkxNN2RhZmwwRERZMHQyMHB4cUVZOGROdHdDb2RJVm9NSEJTTlA3?=
 =?utf-8?B?NTQ0K0E2Y1BrV2VtdmVkcHZuYnU4ZHBodVIxcVM3cVJXWGtNZXJNOEtkTjFO?=
 =?utf-8?B?L2xCMTh3QUltaXUreE9zem9aa2JqSkhSZUt5YVZwYjRYNi9UVjZZOVc4RDBz?=
 =?utf-8?B?NE5IQ1kxSjkrZ0QybzcwVmFxRUJIZnMyczBKdjlHVWx5Q2RYc0FKOXQ0Y2Ny?=
 =?utf-8?B?R0R4MUdiTTk1dmhySSt5eFkwSnZZVzRqQ1l1eVVZM1pxcGNoRFlUMDFWYzFW?=
 =?utf-8?B?WGM2T2g4NGI1dkpuRFU5c3R1Vnh4WHBDaUVpcEtBQmN0VjJkYytjSDQwOE4z?=
 =?utf-8?B?Vy9DOTBEenVMdVFVdC9GTllVNEc2czNZSGlYWXcvemhGYlVaNC9zblZZVEsr?=
 =?utf-8?B?U25NbzFHeDdKN3o4Q1R4WmZlNFhmOWhYYTV3WG03THk5bW1EWUw4YUd5ajNI?=
 =?utf-8?B?WDZLZ3NKTnVKaXRkQVNMcEU3RHNXWFZ5ZThYN1J0bWRPNFRBSUJubFFERFJS?=
 =?utf-8?B?OXROMzU0empIaXZTOWcyL1NjcHJPVDZGNTlUM1lQMXZOZ1h0aURXWWdOMWZs?=
 =?utf-8?B?WE1GZ053ZzkzakFyRFRZZUp0ZU1FTTkzL1gxMEdTVE5NLzV6S2dFczJRV3Rx?=
 =?utf-8?B?QmUvMUxXbXA1NkZwRC9QOWMrQlBsakp3NjNwbHVpb291bmVBVExGUUhTUkFZ?=
 =?utf-8?B?VzBhbmJkZURrZmhVcHYxK203Vyt2WU9FN1QxT2I2cHJybUFIK1plY0E4RlJW?=
 =?utf-8?B?TjFNSjdvYWJIMHpvamNhM2l6YnlXRHZwdFExaFZadHMvN1BYZ3FjTGdKSHho?=
 =?utf-8?B?bjZVNzVzWUtqdWtXbGJKdnhLbXlnQ3FqZkM3T29XM0lvNXJtdW9JRklXVVQy?=
 =?utf-8?B?bVFOZjhmMElnM1dhSytGN1FKWCtHOFZQeGd2cGwrNlZwZUt6R0lJakpDUzVS?=
 =?utf-8?B?WmVNeCt1cllwZStGd0tpL253ZE1EODRqK3dTckVZMDVQS0NoRCtza2wvanZS?=
 =?utf-8?B?ZFRtVVdrMVRqOURDV2w0Qk5pUGdYcnk3RGZJMW5vWnJ5OUJQV2lhdHEzUENK?=
 =?utf-8?B?Q1FPL2J5UVcwTEFHdU9OWkJMUmM3YVNpb29pSDY4SXRnOW1qdkE1MHpYMDRW?=
 =?utf-8?B?SDhEM0VOMHFtME9rbnBQVHlvSTY1NnZ6Qzkra3M4Y2ppbkpnVDJvWDJPTXJt?=
 =?utf-8?B?cnFaQVR5djkxZ1V6Ym5LeHgxb3hBZHVyQkRvYkNvZ3Y4U05NVlhIK2UvbmlM?=
 =?utf-8?B?K012b0lmT29GdDVraTJwV1dLeDhFOHlSTTdZdm1jc014dUo0UzRJVHRRb0ty?=
 =?utf-8?B?SGNSWHdBbDNCclZtM3BlQTlrSWpBZlB2SElXOUd3TGZuTGpUQUtURXEyZHRB?=
 =?utf-8?Q?cVbrpoqeXKkJA2b0w9?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cfde9982-0a7e-4ebb-7678-08df51bda11c
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:18:20.6030
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WGPYvza03SNDBnx8DPHXptNbeOGh5z81p4RZFyiTGDy8CQ4KyW56yLrkCmMxi22T
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0AEDE5C3D

pmdp_invalidate() sets _SEGMENT_ENTRY_INVALID, but that bit alone does
not make the entry pmd_protnone(). Also clear the _SEGMENT_ENTRY_READ
bit to achieve it, so that GUP-fast can no longer grab a reference on the
folio mapped by the invalidated pmd.

Code can invalidate a PMD and then based on folio refcount decides
whether it may drop the mapping. That relies on GUP-fast backing off
from an invalidated PMD, as it does on x86, arm64, and powerpc.
For example, lazyfree THP discard is about to use pmdp_invalidate() to
prevent GUP-fast before dropping a lazyfree folio.

With CONFIG_PAGE_TABLE_CHECK, pmdp_invalidate() already clears
_SEGMENT_ENTRY_READ, which makes the entry pmd_protnone(), so GUP-fast
does not follow it. Do that unconditionally. As noted in commit
7b4dde5e40ad6 ("s390/pgtable: Add s390 support for page table check"),
an invalidated PMD that is pmd_protnone() is fine for the remaining
pmd_protnone() users, which run under the page table lock or are
lockless walkers that should not follow it anyway.

To: Alexander Gordeev <agordeev@linux.ibm.com>
To: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
To: Vasily Gorbik <gor@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Sven Schnelle <svens@linux.ibm.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Reviewed-by: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Signed-off-by: Zi Yan <ziy@nvidia.com>
---
 arch/s390/include/asm/pgtable.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index 2d5c2ab06de98..fe1ba746203ab 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -1781,10 +1781,14 @@ static inline pmd_t pmdp_invalidate(struct vm_area_struct *vma,
 	pmd_t pmd = *pmdp;
 
 	VM_WARN_ON_ONCE(!pmd_present(pmd));
+	/*
+	 * _SEGMENT_ENTRY_INVALID alone also marks an old (not young) entry,
+	 * which lockless walkers like GUP-fast may follow. Clear
+	 * _SEGMENT_ENTRY_READ too, so the invalidated entry is pmd_protnone()
+	 * and is not followed, and page table check does not count it.
+	 */
 	pmd = set_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_INVALID));
-#ifdef CONFIG_PAGE_TABLE_CHECK
 	pmd = clear_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_READ));
-#endif
 	page_table_check_pmd_set(vma->vm_mm, addr, pmdp, pmd);
 	pmd = pmdp_xchg_direct(vma->vm_mm, addr, pmdp, pmd);
 	return pmd;

-- 
2.53.0

