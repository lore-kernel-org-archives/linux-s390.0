Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.195.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796335751;
	b=3wAgCPPd0ApltLcr28rZUae9wAtgh01XuIOaB+zS/4Nfl8GuO3uPvFmoMgdkSTL1fxHX
	 zwnJkFBa3wfs4Qm5oEKTEF1TtiWmxB9czxso72iLeegIR04JT+HRzSWvFwQcOHZ2vCPjP
	 S6MJALtMsubNgl1GXOZ/KQjWUdd/7OvcSQkf6ROsbSVyjW72hV/6K9x3w6FN8qDmJNSsF
	 DTgx9W1+pKUKdy1u0bvAuxqcZiprrL7Epq+RoG1wf8xW0T7Xo/3/3nZTz0pt+Yiuzns3n
	 vYv5IyWy93nFUpUuR67d6C6JZj1ZuynRgamH9dxacW9TaxtsOEdbE4VpZtvx9o/TH+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335751;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=wOwSJCq3o39cgLd3si5FHm/teXkK+WFgkA0Vpop1AFg=;
	b=sijkPHJhgfgSHOVu1r40yWEAZkAxR/4yQdUhk+dq1Ww/VXwazuKuj4Yv4+sSmRdM6T97
	 9zBqtWo71DsTRzKnFVeVM9V6E7idBlPY2xNXPdtMAvXzRnTVJFEnReDDVT1yeDvLzvQuS
	 HTsY/+sFgBnfM1C7z5SZFA8nf9V58zFBaiVoiBHLGuKyOpusDV5ljUDiCzdrnkSgQsohW
	 wdiK76u8D+aSOazQ3MAHN9Sq+qrBKa16MOUhtZg4Uc365RNcd4FGUDpphSNzfGALXjKDR
	 q8t8bmsp3Mun9yTaG5mVh8GTX0PHzSCdgx63QmysOoq0KdPArELITrj+bZTd/gq6guA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=b4SUVf1g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.195.86
Received: from CWXP265CU008.outbound.protection.outlook.com (mail-ukwestazon11020086.outbound.protection.outlook.com [52.101.195.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22A4606A32C;
	Thu,  3 Dec 2026 22:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E22A4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=b4SUVf1g
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IU7BNYvb4y+PV/zBiFJXTfRrMeDKQlsu+Qk7OQnFsHcuDXzCVngWije1PjySpgGjDg9N/CwA1Cgc2vQ9mOtHjG+iuu6BmnzZE7Z8CFFf69OO2VOXDOpiyDE1SGnhfWSRCTpjdkLtHW2F6I2xgZTxsn+PoUX2hDvodijZohzZGCEV4BKte5cpLsb7FvVyBr3JIq5PXM4YHTiB4AcQVWnoF5qu9Dz6Ymv7kUd/yvAaUZNbYbE7EYI6JmqIRCoSzfkxjRMS17M921s6vRq1xP+BXoCZXtxMK2H8bianUpHC737B3ZAZwjvZn3yXDp20eTGQ3uLid2qidC3iGtL/qsPZQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wOwSJCq3o39cgLd3si5FHm/teXkK+WFgkA0Vpop1AFg=;
 b=fzK/KUccl/S4eHcseEtRudYgzdF3YR+n62xs2SngQLxOch+MltrjIdOBVpX1hjmIJuYKMg0/XWC1kTJdFmFWHrFWGKRDE30JYTKtRbxFtI2QIHNtOHOgrHarn+47b1Up0YYLxzOEDNuhH5080Q+J1mf2cVpT3BJDU7g3FnaRqNqaj1sdJiSaI6naJy43PrjsteTBltHdqVMzC4Ms/qJivlPP8bPSyHNw6YSCeA3jfB+DpUWoKVNCFor9L/1edF4lndu97j0xME4pkXC+tHivJuX2l/EbnBgo7j+h3aHeXGElk4CXjttxC5FlYPfqhdzIf2auFRVsOBTqFBwKFzepoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wOwSJCq3o39cgLd3si5FHm/teXkK+WFgkA0Vpop1AFg=;
 b=b4SUVf1gPGdht19W7LZ42FIww+ZElUtJJCwWnxMC544pA7Jo1bnNcrfvaE/oISVMfP4HGWeXhu3MamYMdJPfdvTeMe2QoV4WElzXq2rJ0n2c7YPLOOrPtJOhp8UFjMwE2JXSFFuBcMe+yt5F+ojxOUZ05Lcf7eY2721vR42FwGc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LOYP265MB2048.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:110::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 22:09:07 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 22:09:07 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 22:09:06 +0000
Message-Id: <DNBFVLGLPA40.5ZXZNDBQWWUB@garyguo.net>
Subject: Re: [PATCH v1 1/1] s390/rust: Use -Cforce-frame-pointers instead of
 -Ctarget-feature=+backchain
From: "Gary Guo" <gary@garyguo.net>
To: "Jan Polensky" <japo@linux.ibm.com>, "Gary Guo" <gary@garyguo.net>,
 "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik"
 <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>,
 "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven Schnelle"
 <svens@linux.ibm.com>, "Miguel Ojeda" <ojeda@kernel.org>,
 <linux-s390@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261202163721.2587240-1-japo@linux.ibm.com>
 <CANiq72mbU5Tkb9BW4W2UNa-aJR+W6R6w2Gj5vbsq_2it0JyVWQ@mail.gmail.com>
 <DNAESICFLPTB.1WNSVCP5H9PH1@garyguo.net>
 <axHOn0zBYPZVwam_@li-276bd24c-2dcc-11b2-a85c-945b6f05615c.ibm.com>
In-Reply-To: <axHOn0zBYPZVwam_@li-276bd24c-2dcc-11b2-a85c-945b6f05615c.ibm.com>
X-ClientProxiedBy: LO4P265CA0194.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:318::9) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LOYP265MB2048:EE_
X-MS-Office365-Filtering-Correlation-Id: 6537cf01-aa5b-4e69-b38d-08df518a0c8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|7416014|366016|376014|1800799024|261022105027099003|261028144727099003|10067099003|261026121527099003|261026140227099003|261009223027099003|56012099006|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	fqWjGZjVxSoMMlSEhJU0N+Kc6Qubxd8Wk0Lf/uh4z7YdzTek/pPDsSFjkGDvQBZhWhYf4uJCJpwJeKXD72sWMJ2BKRkYuEVdcjdn9iGBiYDD+XeUrpKXHkMINPPERBLJmB38mepkMzXxTzg+agCRsoffkLiaSNP1M7QIQbMuz5SWS50U03sJKSWcaTlxBkA1slyNm89laE1wLr11LqkbjFPC+jpdkZe6oZ/8f6ATZmi8NyozM/c0+EoDuF7ctVfuUerU0XHGyIO9EUDmzyiBgJPu2ifctI9fSb+3goWKHc2GGr/PnQS2tcHvV2Dc3HPWi+U4EkV0o+gKKNdUtS34lNlfC0bBxc49eNLucnkXO/qyTT9R3PVWqdFcQa0lXT+R7LK79488AFZMh3FNVP0Nh4Nps0GDh9hdeiyC2JUYoJ/+BP7Vr1Ksp5qG75Qtkx5TpEolkS9K5kDc5ONcyEhIprlJKIgF1e2IC2qQe3t6pY7eSpqSXZMUw4V955Ip4eVjwV77ijqt8LO21sXs6ZKo82p8CIaArui57nIHhgEqdkTSZjWedbIxdwY0WApNcnc295oZ1aHYlgg70c8g/aumHzwzDZipin2n69RFxFIqAFN8yI0XTjbgF1TdIz0kzlxZhh1kLP20bT9d4wztxpzLD+xEZ6Eh6ACV6fWzrc1ZMqs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(7416014)(366016)(376014)(1800799024)(261022105027099003)(261028144727099003)(10067099003)(261026121527099003)(261026140227099003)(261009223027099003)(56012099006)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a3N0SEk4K2RJV21EZERFaWZCeHNaVnRDYUFXZzBVcWZSaTB6ZnhzSWw5OWUw?=
 =?utf-8?B?MldtakVFVVBkd0tCWXZISkxCMU9FQS9TNUhubUtPb1R2b0pEVUlPSllRUVE3?=
 =?utf-8?B?cFdPNFlmN3BqVmtUeDNMNzNQTVRFZVpHZ005VGtSNkFxQ0dnSC9Ld3FpRis3?=
 =?utf-8?B?RzdXaW51UExRTGFxNjdhSDFFSm8vYTVjY0ZaWm9XQm1ZS1QvbFpWdVdTMXl6?=
 =?utf-8?B?NVVMK1E5SU9FdW9rVitqSzd6R1VMaU81UktaMmo5WkVVOTlNU0lNWVNZR1lr?=
 =?utf-8?B?a0NFZzVyanIyWThPTlNORUJ1U3dMelFpbUJyU0xUSG9vUlZlVE1nYWRwamdD?=
 =?utf-8?B?Ynl4Wnh0czFGQXF4ZFFSODhtQjd4bWxqTS80RlBIUVgxUlBKL05OQUhkTUZ5?=
 =?utf-8?B?d3VjamxQUUJiTExhZnBMMEJsaG04eDg0elJtK0NrWkV4YTNUai9LMlE4dmp2?=
 =?utf-8?B?RXZ2emFXSS9TRHg2NThLS1BOaTRWRXNaSkx0empXZ0EvYUpML2FpWmtFWHN0?=
 =?utf-8?B?UEZGNW9oaUg0Q0JGaEhyUVk4QWRxRnh6T3dZWVZvUmJFTDBua3ZqQStvZDNW?=
 =?utf-8?B?MFpYNG1kN1ZlS2dndmhUejJQWGs1NDM4OU9CNVk1L3Fpa1ZFYmhVYXh0cGhp?=
 =?utf-8?B?YThiUEFLaXZFQ0tyUlA1OUtpYU9FeDBCZ0xIRnVmN0wrMmFaTlIzSStTamFD?=
 =?utf-8?B?d2JLSFRMUTJIWVczQnBoaVJpaXh6bWRCRUFHRis3cGNna1NLNHlEVWpEUHRC?=
 =?utf-8?B?M0VmSGZxV2xjZjhiVkJVMXFiYVNZYjREVTdEWjZjTjN2Sk5GeHpFMjIwczFy?=
 =?utf-8?B?VDNyaUV3dzkxQ1k5UU96M0tPOU14c1VjbmtYN0NLTXZQdkRLZDFJNnBLN0Ix?=
 =?utf-8?B?NHRmR2xqMWVadlBqaWxPYkdmakhpUURqbnpBMnk4MnIzZThTUDlTL2JKSmJy?=
 =?utf-8?B?U1A1ZHlQZWY5TWVuU1Eya2pVbUlxYy90REFGenVCQjJDcTRoek10U2kxSHJP?=
 =?utf-8?B?ZGRwbi9ZMjFocjdXWFk0bVpwODQ0Z0Jmc2F3dFNFdk14RU9GSjBTb1VDTXJz?=
 =?utf-8?B?M0Qzb0lUTkNMMDMwU2ZDdXpyT3FTeC9RYTVJbkdhMEV3VjJpUEZWS1BVVE84?=
 =?utf-8?B?dytNSXRmTFpJQXBGMjBXUk9ucGI0WnBNVHdqOEplTDN6M2FJbkpBajNWODkw?=
 =?utf-8?B?SWRzM0lFNjl0V09qam1aVTNxaHdtMWR3TkxHd0k2LzZ3WitTMy94RDNudDd3?=
 =?utf-8?B?ejRwellYblR4bkNjcUNvZzhlYkQvRUVEb1NwN3doSitubE5NY0JoVjlZTUs3?=
 =?utf-8?B?YXM1WTh5UzkyemR6MjFzRStIVm5HZEgyaVNCUDIyN2hKSWtDT2hFK1FpcjNU?=
 =?utf-8?B?WCtPU2x4clQxOURSYTFOYW9wazEzWXlNcWlxalNaVzluY3VZS3BuWmt4S0dk?=
 =?utf-8?B?MXcxNWF2Y2E5QlF0ckJuN09Ec2YxRGdwa0dRRjZrOWR1Q3J5OStkdlhtZFRV?=
 =?utf-8?B?WWQzNkxOZ3FxMnozcUdGNUpWN3pwQy9XdnlJUEtxM25sblRLTE5ET2todG1r?=
 =?utf-8?B?WDhaVUw1d0hXejRHOUI1Q0RYYXNZUmVRQ2FlaTBaKzM0UFhDZm1SRWN5VzUw?=
 =?utf-8?B?b2gxalB0Vjl4aEgvTjQxd3pRbmtCNWJRMHR6eCtpQVJkV0Z4cXlOYUtjQ0xM?=
 =?utf-8?B?cDFUZHhMR0tDbHhjeFE1MjdsMVh2MHYwTDY0Q01SOTZvZnEvNHNpbm5RaFpN?=
 =?utf-8?B?QjBOb2ZXakkzMCtXWjV6TmNuMTA5NFFvR3FsOUZ5N1BtQ0tpZm0vME5YYlRZ?=
 =?utf-8?B?bWFTOWVxT2lTMzEwWXlSVEVJREg3c3F4NDZXMnVqY1J1NzZkOEZSV3lkbXM2?=
 =?utf-8?B?VHNvd2tUdjlNOWNmN0FjdmVzR1ZmVkRYMHIxNlpKOUJuMll3RXNwN1h3VFFF?=
 =?utf-8?B?bkQ2NjhmNkxnVmEyY2UxbWhXQ3VMQlUreEVJNVF1c05tSUd2Tk80aWR1Ri9O?=
 =?utf-8?B?YzcycDFHLzFTQUpxcnN1UG9xZk9MN3lGbGlJaWRsdityUnEraE9HVUtqYWtm?=
 =?utf-8?B?MEFQczM5ZE51aVFMZVU5Wk5ISHB3dSttbUQ3VGxNc0JyQTdKTnpsL25DdHZI?=
 =?utf-8?B?SlhSM05hOWxMTUNZQ2FqaXlYaDhRZ0g1V1BPK2F2K2piNmNLZE9IS2ZmMEEx?=
 =?utf-8?B?NTc0UWdsMkd5eTFUSzlITzYrenpSSEVXUE84eHFLa095OWVTV05VdkRlYzBN?=
 =?utf-8?B?MzhKelh3UzkvdWEwb3A3VUpzbjdLeW9UL0RoaE5FQWE2OWE4VzB2aEhOYUll?=
 =?utf-8?B?SUthdk1tV2hRMkNwVmZORW9BWHd2bmFqb2RSRVZKQ0Vsc1dQb0FsQT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 6537cf01-aa5b-4e69-b38d-08df518a0c8c
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 22:09:06.9612
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wIuD8i6INnAoNHSbXEcjELDhRxpvZ+bQZL+Pk678sQhlGDqYq0y9RZjBvRvxiZbiv2zMt7gmGZXi7Yq+KcyZrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOYP265MB2048

On Thu Dec 3, 2026 at 8:18 PM GMT, Jan Polensky wrote:
> Hi Miguel, Gary,
>
> thanks for the feedback.
>
> On Wed, Dec 02, 2026 at 05:05:23PM +0000, Gary Guo wrote:
>> Or switch on probe so that as long as `-Ctarget-feature=3D+backchain` is
>> accepted then still pass it.
>>
>> We can unconditionally enable -Cforce-frame-pointers.
>
> Right, older rustc releases (1.96 to 1.101 for s390) do not enable
> backchain through -Cforce-frame-pointers; that only came with
> rust-lang/rust#163315 (milestone 1.102.0). Passing only
> -Cforce-frame-pointers=3Dy there would silently drop the backchain, so
> a plain switch is not an option.
>
> One way to handle both is to probe, so no version number is needed
> (and it also covers 1.102 nightlies from before the change landed):
>
>     KBUILD_RUSTFLAGS +=3D --target=3Ds390x-unknown-none-softfloat -Zpacke=
d-stack
>     KBUILD_RUSTFLAGS +=3D $(call rustc-option,-Ctarget-feature=3D+backcha=
in,-Cforce-frame-pointers=3Dy)
>
> I tested this with a 1.102.0-nightly: the probe is rejected and the
> stable flag is used; with a rustc that accepts +backchain, only that
> flag is used.
>
> The downside is that rustc < 1.102 keeps printing
>
>     warning: unstable feature specified for `-Ctarget-feature`: `backchai=
n`
>
> as it already did with the current code (see the discussion on the
> s390 enablement series). The alternative to avoid that for good is to
> raise the minimum rustc version for s390 to 1.102.0 in
> scripts/min-tool-version.sh and pass only -Cforce-frame-pointers=3Dy.
> Since s390 Rust support is new, few users are affected, but it
> means no released rustc is usable until 1.102 is out.
>
> Do you have a preference between the probe (as above), a version-based
> switch with rustc-min-version, or just raising the minimum version?

I think keeping the backchain probe isn't a big deal even with warnings, bu=
t
incrementing minimum rustc version for s390 sounds reasonable too. Ultimate=
ly
it's up to the s390 folks to decide.

> I will add a Fixes: 3f70ebe63858 ("s390: Enable Rust support") in v2,
> as suggested by Sashiko, since it points to where the flag came from.

I don't think this is a fix (the old code is not buggy, just that new stabl=
e
compiler expects something different). A cc stable tag should suffice.

Best,
Gary

